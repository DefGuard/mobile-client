import 'dart:async';

import 'package:clock/clock.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mobile/data/client_identity.dart';
import 'package:mobile/data/db/database.dart';
import 'package:mobile/data/proxy/device_verification.dart';
import 'package:mobile/enterprise/device_verification/device_status.dart';
import 'package:mobile/enterprise/device_verification/verification_error.dart';
import 'package:mobile/enterprise/device_verification/verification_session.dart';
import 'package:mobile/enterprise/device_verification/verification_socket.dart';
import 'package:mobile/enterprise/device_verification/verification_waiter.dart';
import 'package:mobile/logging.dart';
import 'package:mobile/open/api.dart';
import 'package:mobile/utils/instance_secrets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_verification_controller.g.dart';

sealed class DeviceVerificationState {
  const DeviceVerificationState();
}

final class VerificationStarting extends DeviceVerificationState {
  const VerificationStarting();
}

final class VerificationPending extends DeviceVerificationState {
  final String code;
  final DateTime codeValidUntil;
  final Duration period;
  final DateTime expiresAt;

  const VerificationPending({
    required this.code,
    required this.codeValidUntil,
    required this.period,
    required this.expiresAt,
  });
}

final class VerificationResolved extends DeviceVerificationState {
  final VerificationOutcome outcome;

  const VerificationResolved(this.outcome);
}

final class VerificationFailed extends DeviceVerificationState {
  final DeviceVerificationFailure failure;

  const VerificationFailed(this.failure);
}

final proxyApiProvider = Provider<ProxyApi>((_) => proxyApi);

final verificationSocketFactoryProvider =
    Provider<VerificationSocket Function()>(
      (_) =>
          () => VerificationSocket(clientIdentity),
    );

/// Verifies this device for one instance. Disposing it only stops the wait, the
/// session lives on in core and starting again joins it.
@riverpod
class DeviceVerification extends _$DeviceVerification {
  // keeps a renewed code clear of the period boundary
  static const _renewalMargin = Duration(milliseconds: 250);

  int _run = 0;
  VerificationSession? _session;
  VerificationWaiter? _waiter;
  Timer? _codeTimer;

  @override
  DeviceVerificationState build(int instanceId) {
    ref.onDispose(_stop);
    unawaited(Future.microtask(_start));
    return const VerificationStarting();
  }

  Future<void> restart() async {
    _stop();
    state = const VerificationStarting();
    await _start();
  }

  /// Call on app resume, the system suspends sockets and timers in background.
  void recheck() {
    if (state is! VerificationPending) return;
    _showCode();
    _waiter?.recheck();
  }

  void _stop() {
    _run++;
    _codeTimer?.cancel();
    _waiter?.cancel();
    _waiter = null;
    _session = null;
  }

  Future<void> _start() async {
    if (!ref.mounted) return;
    final run = _run;
    bool isStale() => !ref.mounted || run != _run;

    final db = ref.read(databaseProvider);
    final api = ref.read(proxyApiProvider);
    final openSocket = ref.read(verificationSocketFactoryProvider);
    DeviceVerificationState result;
    try {
      final instance = await db.managers.defguardInstances
          .filter((row) => row.id(instanceId))
          .getSingle();
      final token = await instance.pollingToken();
      if (token == null) {
        reportMissingSecret(instance.logName, "Proxy token");
        throw const DeviceVerificationException(.missingToken);
      }
      final proxyUrl = Uri.parse(instance.proxyUrl);
      final session = VerificationSession.fromResponse(
        await api.startDeviceVerification(proxyUrl, token),
      );
      await liftDeviceBlock(db, instanceId);
      if (isStale()) return;

      talker.info(
        "Device verification ${session.sessionId} of ${instance.logName} started",
      );
      _session = session;
      _showCode();
      final waiter = _waiter = VerificationWaiter(
        api: api,
        proxyUrl: proxyUrl,
        session: session,
        readToken: instance.pollingToken,
        openSocket: openSocket,
      );
      final status = await waiter.wait();
      if (status == null) return;

      talker.info(
        "Device verification ${session.sessionId} ended: ${status.outcome.name}",
      );
      if (status.outcome == .verified) {
        await setDeviceStatus(db, instanceId, .verified);
      } else if (status.outcome == .blocked) {
        await setDeviceStatus(db, instanceId, .blocked);
      }
      result = VerificationResolved(status.outcome);
    } on DeviceVerificationException catch (e, st) {
      talker.error("Device verification of instance $instanceId failed", e, st);
      if (e.failure == .deviceBlocked) {
        await setDeviceStatus(db, instanceId, .blocked);
        result = const VerificationResolved(.blocked);
      } else {
        result = VerificationFailed(e.failure);
      }
    } catch (e, st) {
      talker.error("Device verification of instance $instanceId failed", e, st);
      result = const VerificationFailed(.unexpected);
    }
    if (isStale()) return;
    _stop();
    state = result;
  }

  void _showCode() {
    _codeTimer?.cancel();
    final session = _session;
    // past expiry the waiter is about to report the outcome
    if (session == null || session.isExpired) return;
    final (:code, :validUntil) = session.currentCode;
    state = VerificationPending(
      code: code,
      codeValidUntil: validUntil,
      period: session.period,
      expiresAt: session.expiresAt,
    );
    _codeTimer = Timer(
      validUntil.difference(clock.now()) + _renewalMargin,
      _showCode,
    );
  }
}
