import 'dart:async';
import 'dart:math' as math;

import 'package:clock/clock.dart';
import 'package:mobile/data/proxy/device_verification.dart';
import 'package:mobile/enterprise/device_verification/verification_error.dart';
import 'package:mobile/enterprise/device_verification/verification_session.dart';
import 'package:mobile/enterprise/device_verification/verification_socket.dart';
import 'package:mobile/logging.dart';
import 'package:mobile/open/api.dart';

/// Waits for the administrator's decision until it comes, the session expires
/// or the wait is cancelled. Transient failures are retried.
class VerificationWaiter {
  // lets an outcome sent right at expiry win over the local deadline
  static const _expiryGrace = Duration(seconds: 5);

  final ProxyApi api;
  final Uri proxyUrl;
  final VerificationSession session;
  // asked on every attempt because a config refresh can rotate the token
  final Future<String?> Function() readToken;
  final VerificationSocket Function() openSocket;
  final Duration initialBackoff;
  final Duration maxBackoff;

  late Duration _backoff = initialBackoff;
  Completer<void>? _interrupt;
  bool _isCancelled = false;

  VerificationWaiter({
    required this.api,
    required this.proxyUrl,
    required this.session,
    required this.readToken,
    required this.openSocket,
    this.initialBackoff = const Duration(seconds: 2),
    this.maxBackoff = const Duration(seconds: 15),
  });

  /// Returns null when cancelled.
  Future<DeviceVerificationStatus?> wait() async {
    final deadline = session.expiresAt.add(_expiryGrace);
    while (!_isCancelled) {
      final remaining = deadline.difference(clock.now());
      if (remaining <= Duration.zero) return _expired();

      final interrupt = _interrupt = Completer<void>();
      final deadlineTimer = Timer(remaining, _wake);
      try {
        final status = await Future.any<DeviceVerificationStatus?>([
          _attempt(interrupt),
          interrupt.future.then((_) => null),
        ]);
        if (status != null && !_isCancelled) return status;
      } finally {
        deadlineTimer.cancel();
        _wake();
      }
    }
    return null;
  }

  /// Drops the current connection and asks again at once.
  void recheck() {
    _backoff = initialBackoff;
    _wake();
  }

  void cancel() {
    _isCancelled = true;
    _wake();
  }

  void _wake() {
    final interrupt = _interrupt;
    if (interrupt != null && !interrupt.isCompleted) interrupt.complete();
  }

  /// Returns null when there is no decision yet.
  Future<DeviceVerificationStatus?> _attempt(Completer<void> interrupt) async {
    final token = await readToken();
    if (token == null) throw const DeviceVerificationException(.missingToken);
    if (interrupt.isCompleted) return null;

    final socket = openSocket();
    unawaited(interrupt.future.then((_) => socket.close()));
    try {
      final status = await _transientAsNull(
        () => socket.wait(
          proxyUrl: proxyUrl,
          token: token,
          sessionId: session.sessionId,
        ),
      );
      if (status != null && status.outcome.isFinal) return status;
    } finally {
      socket.close();
    }
    if (interrupt.isCompleted) return null;
    if (socket.wasConnected) _backoff = initialBackoff;

    // Names the reason of a refused upgrade, and keeps working where sockets
    // cannot connect, like behind a user-installed CA that dart:io ignores.
    final status = await _transientAsNull(
      () => api.deviceVerificationStatus(proxyUrl, token, session.sessionId),
    );
    if (status != null && status.outcome.isFinal) return status;

    await _sleep(_backoff, interrupt);
    if (interrupt.isCompleted) return null;
    _backoff = Duration(
      microseconds: math.min(
        _backoff.inMicroseconds * 2,
        maxBackoff.inMicroseconds,
      ),
    );
    return null;
  }

  Future<DeviceVerificationStatus?> _transientAsNull(
    Future<DeviceVerificationStatus> Function() request,
  ) async {
    try {
      return await request();
    } on DeviceVerificationException catch (e) {
      if (!e.isTransient) rethrow;
      talker.debug(
        "Waiting for device verification ${session.sessionId} failed, will retry: $e",
      );
      return null;
    }
  }

  static Future<void> _sleep(Duration duration, Completer<void> interrupt) {
    if (interrupt.isCompleted) return Future.value();
    final slept = Completer<void>();
    final timer = Timer(duration, slept.complete);
    return Future.any([
      slept.future,
      interrupt.future,
    ]).whenComplete(timer.cancel);
  }

  DeviceVerificationStatus _expired() => DeviceVerificationStatus(
    sessionId: session.sessionId,
    outcome: .expired,
    expiresAt: session.expiresAt.millisecondsSinceEpoch ~/ 1000,
  );
}
