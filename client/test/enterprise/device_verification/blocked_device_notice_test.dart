import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile/enterprise/device_verification/blocked_device_notice.dart';
import 'package:mobile/enterprise/device_verification/device_status.dart';
import 'package:mobile/enterprise/device_verification/device_verification_controller.dart';
import 'package:mobile/open/riverpod/router/router.dart';
import 'package:mobile/open/screens/instance/widgets/device_blocked_dialog.dart';

class _IdleVerification extends DeviceVerification {
  @override
  DeviceVerificationState build(int instanceId) => const VerificationStarting();
}

void main() {
  final dialog = find.byType(DeviceBlockedDialog);
  late StreamController<Set<int>> blocked;
  late GoRouter router;
  late ProviderContainer container;

  Future<void> start(WidgetTester tester, {String location = '/home'}) async {
    blocked = StreamController();
    addTearDown(blocked.close);
    router = GoRouter(
      initialLocation: location,
      routes: [
        for (final path in ['/', '/home'])
          GoRoute(path: path, builder: (_, _) => Text(path)),
      ],
    );
    addTearDown(router.dispose);
    container = ProviderContainer(
      overrides: [
        routerProvider.overrideWithValue(router),
        blockedInstanceIdsProvider.overrideWith((_) => blocked.stream),
        deviceVerificationProvider(1).overrideWith(_IdleVerification.new),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    container.listen(blockedDeviceNoticeProvider, (_, _) {});
    await tester.pumpAndSettle();
  }

  Future<void> report(WidgetTester tester, Set<int> ids) async {
    blocked.add(ids);
    await tester.pumpAndSettle();
  }

  testWidgets('opens once for every new block', (tester) async {
    await start(tester);
    await report(tester, {});
    await report(tester, {1});
    expect(dialog, findsOneWidget);
    await report(tester, {1, 2});
    expect(dialog, findsOneWidget);

    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(dialog, findsNothing);

    await report(tester, {});
    expect(dialog, findsNothing);
    await report(tester, {1});
    expect(dialog, findsOneWidget);
  });

  testWidgets('stays closed for a block known at startup', (tester) async {
    await start(tester);
    await report(tester, {1});
    expect(dialog, findsNothing);
  });

  testWidgets('leaves the block to a running verification', (tester) async {
    await start(tester);
    final verification = container.listen(
      deviceVerificationProvider(1),
      (_, _) {},
    );
    await report(tester, {});
    await report(tester, {1});
    expect(dialog, findsNothing);

    verification.close();
    await tester.pumpAndSettle();
    expect(dialog, findsNothing);
  });

  testWidgets('waits for the splash to finish', (tester) async {
    await start(tester, location: '/');
    await report(tester, {});
    await report(tester, {1});
    expect(dialog, findsNothing);

    router.go('/home');
    await tester.pumpAndSettle();
    expect(dialog, findsOneWidget);
  });
}
