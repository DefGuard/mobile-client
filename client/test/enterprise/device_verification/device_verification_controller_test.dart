import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mobile/data/db/database.dart';
import 'package:mobile/data/db/enums.dart';
import 'package:mobile/data/plugin/plugin.dart';
import 'package:mobile/data/proxy/device_verification.dart';
import 'package:mobile/data/proxy/enrollment.dart';
import 'package:mobile/enterprise/device_verification/device_status.dart';
import 'package:mobile/enterprise/device_verification/device_verification_controller.dart';
import 'package:mobile/enterprise/device_verification/verification_error.dart';
import 'package:mobile/enterprise/refresh_instance.dart';
import 'package:mobile/logging.dart';
import 'package:mobile/open/riverpod/plugin/plugin.dart';
import 'package:mobile/open/widgets/toaster/toast_manager.dart';
import 'package:mobile/plugin.dart';
import 'package:mobile/utils/instance_secrets.dart';
import 'package:mobile/utils/update_instance.dart';
import 'package:wireguard_plugin/wireguard_plugin.dart';

import 'fake_edge.dart';

class _FakePlugin extends WireguardPlugin {
  int closed = 0;

  _FakePlugin() : super(talker: talker);

  @override
  Future<void> closeTunnel() async => closed++;
}

void main() {
  late FakeEdge edge;
  late AppDatabase db;
  late ProviderContainer container;
  late _FakePlugin plugin;

  final provider = deviceVerificationProvider(1);

  setUp(() async {
    edge = await FakeEdge.bind();
    db = AppDatabase(NativeDatabase.memory());
    plugin = _FakePlugin();
    FlutterSecureStorage.setMockInitialValues({
      tokenStorageKey('uuid', 7): 'token',
    });
    await db
        .into(db.defguardInstances)
        .insert(
          DefguardInstancesCompanion.insert(
            name: 'Defguard',
            uuid: 'uuid',
            url: 'https://vpn.example',
            deviceId: 7,
            proxyUrl: edge.url.toString(),
            username: 'user',
            enterpriseEnabled: true,
            pubKey: 'pubkey',
            mfaKeysStored: false,
          ),
        );
    container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        proxyApiProvider.overrideWithValue(edge.api),
        verificationSocketFactoryProvider.overrideWithValue(edge.openSocket),
        wireguardPluginProvider.overrideWithValue(plugin),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    await edge.close();
    await db.close();
  });

  Future<DefguardInstance> instance() =>
      db.select(db.defguardInstances).getSingle();

  Future<T> reach<T extends DeviceVerificationState>() async {
    container.listen(provider, (_, _) {});
    await eventually(() => container.read(provider) is T);
    return container.read(provider) as T;
  }

  test('shows a code while waiting', () async {
    container.listen(provider, (_, _) {});
    expect(container.read(provider), isA<VerificationStarting>());

    final pending = await reach<VerificationPending>();
    expect(pending.code, matches(RegExp(r'^\d{6}$')));
    expect(pending.codeValidUntil.isAfter(DateTime.now()), isTrue);
    expect(pending.period, const Duration(seconds: 60));
  });

  test('renews the code at the end of its period', () async {
    edge.start = (200, startBody(period: 1));
    final first = await reach<VerificationPending>();
    await eventually(
      () => switch (container.read(provider)) {
        VerificationPending(:final code) => code != first.code,
        _ => false,
      },
    );
  });

  for (final (outcome, status) in [
    (VerificationOutcome.verified, DeviceStatus.verified),
    (VerificationOutcome.blocked, DeviceStatus.blocked),
    (VerificationOutcome.cancelled, null),
    (VerificationOutcome.expired, null),
  ]) {
    test('${outcome.name} is reported and recorded', () async {
      edge.awaitReplies.add(SendFrame.status(outcome.name));
      final resolved = await reach<VerificationResolved>();

      expect(resolved.outcome, outcome);
      expect((await instance()).deviceStatus, status);
    });
  }

  test('a start refused for a blocked device records the block', () async {
    edge.start = (403, errorBody('device_blocked'));
    final resolved = await reach<VerificationResolved>();

    expect(resolved.outcome, VerificationOutcome.blocked);
    expect((await instance()).deviceStatus, DeviceStatus.blocked);
  });

  test('a started session lifts a block but keeps a verified status', () async {
    await setDeviceStatus(db, 1, DeviceStatus.blocked);
    await reach<VerificationPending>();
    expect((await instance()).deviceStatus, DeviceStatus.unverified);

    await setDeviceStatus(db, 1, DeviceStatus.verified);
    await liftDeviceBlock(db, 1);
    expect((await instance()).deviceStatus, DeviceStatus.verified);
  });

  test('a missing token fails without a request', () async {
    FlutterSecureStorage.setMockInitialValues({});
    final failed = await reach<VerificationFailed>();
    expect(failed.failure, DeviceVerificationFailure.missingToken);
    expect(edge.requests, isEmpty);
  });

  test('restart begins a new session', () async {
    edge.awaitReplies.addAll([
      SendFrame.status('expired'),
      SendFrame.status('verified'),
    ]);
    await reach<VerificationResolved>();
    await container.read(provider.notifier).restart();

    expect(
      container.read(provider),
      isA<VerificationResolved>().having(
        (s) => s.outcome,
        'outcome',
        VerificationOutcome.verified,
      ),
    );
    expect(edge.callsTo('start'), 2);
  });

  test('leaving closes the socket', () async {
    await reach<VerificationPending>();
    await eventually(() => edge.heldSockets.length == 1);
    container.invalidate(provider);
    container.dispose();
    await eventually(() => edge.heldSockets.first.closeCode != null);
  });

  group('device status sync', () {
    InstanceInfo info(Object? status) => InstanceInfo.fromJson({
      'id': 'uuid',
      'name': 'Defguard',
      'url': 'https://vpn.example',
      'proxy_url': edge.url.toString(),
      'username': 'user',
      'enterprise_enabled': true,
      'disable_all_traffic': false,
      'device_status': ?status,
    });

    test('stores reports and keeps the status when none comes', () async {
      for (final (reported, stored) in [
        (1, DeviceStatus.unverified),
        (3, DeviceStatus.blocked),
        (null, DeviceStatus.blocked),
        (0, DeviceStatus.blocked),
        (99, DeviceStatus.blocked),
        (2, DeviceStatus.verified),
      ]) {
        final before = await instance();
        final result = await updateInstance(
          db: db,
          instance: before,
          configs: const [],
          info: info(reported),
        );
        final after = (await instance()).deviceStatus;
        expect(after, stored, reason: '$reported');
        expect(result?.instanceChanged, before.deviceStatus != stored);
      }
    });

    test('disabling enterprise keeps a newer status', () async {
      final stale = await instance();
      await setDeviceStatus(db, 1, DeviceStatus.blocked);
      await disableEnterprise(db, stale);

      final updated = await instance();
      expect(updated.enterpriseEnabled, isFalse);
      expect(updated.deviceStatus, DeviceStatus.blocked);
    });
  });

  test('only the tunnel of a blocked instance is closed', () async {
    container.listen(blockedTunnelGuardProvider, (_, _) {});
    final tunnel = container.read(pluginActiveTunnelStateProvider.notifier);
    PluginTunnelEventData tunnelOf(int instanceId) => PluginTunnelEventData(
      instanceId: instanceId,
      locationId: 1,
      traffic: RoutingMethod.all,
    );

    tunnel.set(tunnelOf(2));
    await setDeviceStatus(db, 1, DeviceStatus.blocked);
    await eventually(
      () =>
          container.read(blockedInstanceIdsProvider).value?.contains(1) ??
          false,
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(plugin.closed, 0);

    tunnel.set(tunnelOf(1));
    await eventually(() => plugin.closed == 1);
    expect(container.read(toastManagerProvider), isNull);
  });
}
