import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile/data/core_versions.dart';
import 'package:mobile/data/db/database.dart';
import 'package:mobile/data/db/enums.dart';
import 'package:mobile/enterprise/device_verification/device_status.dart';
import 'package:mobile/open/screens/instance/device_verification_screen.dart';
import 'package:mobile/open/widgets/dg_badge.dart';
import 'package:mobile/open/widgets/dg_button.dart';
import 'package:mobile/open/widgets/dg_icon_button.dart';
import 'package:mobile/open/widgets/images/dg_logo.dart';
import 'package:mobile/router/routes.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  late AppDatabase db;
  final proxyUri = Uri.parse('https://proxy.example');

  setUp(() async {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    db = AppDatabase(NativeDatabase.memory());
    await db
        .into(db.defguardInstances)
        .insert(
          DefguardInstancesCompanion.insert(
            name: 'Defguard',
            uuid: 'uuid',
            url: 'https://vpn.example',
            deviceId: 7,
            proxyUrl: proxyUri.toString(),
            username: 'user',
            enterpriseEnabled: true,
            pubKey: 'pubkey',
            mfaKeysStored: false,
          ),
        );
  });

  tearDown(() async {
    coreVersions.value = const {};
    await db.close();
  });

  Future<void> openMenu(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp.router(
          routerConfig: GoRouter(
            initialLocation: const InstanceScreenRoute(id: '1').location,
            routes: $appRoutes,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(
      find.byWidgetPredicate((w) => w is DgIconButton && w.icon == 'menu'),
    );
    await tester.pumpAndSettle();
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('Verify is hidden when the core is older than 2.3', (
    tester,
  ) async {
    coreVersions.record(proxyUri, '2.2.1');
    await openMenu(tester);

    expect(find.text('Refresh configuration'), findsOneWidget);
    expect(find.text('Verify'), findsNothing);
    await unmount(tester);
  });

  for (final status in [DeviceStatus.verified, DeviceStatus.blocked]) {
    testWidgets('Verify is hidden for a ${status.name} device', (tester) async {
      coreVersions.record(proxyUri, '2.3.0');
      await setDeviceStatus(db, 1, status);
      await openMenu(tester);

      expect(find.text('Refresh configuration'), findsOneWidget);
      expect(find.text('Verify'), findsNothing);
      await unmount(tester);
    });
  }

  Future<void> addSecondInstance() => db
      .into(db.defguardInstances)
      .insert(
        DefguardInstancesCompanion.insert(
          name: 'Other',
          uuid: 'other',
          url: 'https://other.example',
          deviceId: 8,
          proxyUrl: 'https://proxy.other.example',
          username: 'user',
          enterpriseEnabled: true,
          pubKey: 'pubkey',
          mfaKeysStored: false,
        ),
      );

  Future<void> addLocation() => db
      .into(db.locations)
      .insert(
        LocationsCompanion.insert(
          instance: 1,
          networkId: 11,
          name: 'Warsaw',
          address: '10.0.0.1/24',
          pubKey: 'pubkey',
          endpoint: 'vpn.example:51820',
          allowedIps: '0.0.0.0/0',
          keepAliveInterval: 25,
        ),
      );

  Finder inLocationsRow(Finder matching) => find.descendant(
    of: find.ancestor(of: find.text('Locations'), matching: find.byType(Row)),
    matching: matching,
  );

  for (final isSingle in [true, false]) {
    testWidgets('a blocked device has a badge, single instance: $isSingle', (
      tester,
    ) async {
      if (!isSingle) await addSecondInstance();
      await addLocation();
      await setDeviceStatus(db, 1, DeviceStatus.blocked);
      await openMenu(tester);

      expect(
        inLocationsRow(find.widgetWithText(DgBadge, 'Device blocked')),
        findsOneWidget,
      );
      expect(find.byType(DgLogo), isSingle ? findsOneWidget : findsNothing);
      expect(find.text('Instance'), isSingle ? findsNothing : findsOneWidget);
      expect(find.text('Connect'), findsNothing);
      final button = tester.widget<DgButton>(
        find.widgetWithText(DgButton, 'Blocked'),
      );
      expect(button.disabled, isTrue);
      await unmount(tester);
    });
  }

  for (final isSingle in [true, false]) {
    testWidgets('a verified instance says so, single instance: $isSingle', (
      tester,
    ) async {
      if (!isSingle) await addSecondInstance();
      await addLocation();
      await openMenu(tester);
      expect(find.text('Verified'), findsNothing);

      await setDeviceStatus(db, 1, DeviceStatus.verified);
      await tester.pumpAndSettle();
      expect(inLocationsRow(find.text('Verified')), findsOneWidget);
      expect(find.text('Instance'), isSingle ? findsNothing : findsOneWidget);
      expect(find.byType(DgLogo), isSingle ? findsOneWidget : findsNothing);
      expect(find.byType(DgBadge), findsNothing);
      await unmount(tester);
    });
  }

  testWidgets('Verify appears once a 2.3 core is seen and opens its page', (
    tester,
  ) async {
    await openMenu(tester);
    expect(find.text('Verify'), findsNothing);

    coreVersions.record(proxyUri, '2.3.0');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Verify'));
    await tester.pumpAndSettle();

    final screen = find.byType(DeviceVerificationScreen);
    Finder inScreen(Finder matching) =>
        find.descendant(of: screen, matching: matching);
    // no proxy token is stored in this test
    expect(inScreen(find.text('Verification failed')), findsOneWidget);

    await tester.tap(inScreen(find.text('Close')));
    await tester.pumpAndSettle();
    expect(screen, findsNothing);
    await unmount(tester);
  });
}
