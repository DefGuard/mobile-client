import 'package:clock/clock.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile/data/db/database.dart';
import 'package:mobile/data/db/enums.dart';
import 'package:mobile/enterprise/device_verification/device_verification_controller.dart';
import 'package:mobile/enterprise/device_verification/verification_error.dart';
import 'package:mobile/open/screens/instance/device_verification_screen.dart';
import 'package:mobile/open/widgets/code_row.dart';
import 'package:mobile/open/widgets/toaster/toast_manager.dart';

const _instance = DefguardInstance(
  id: 1,
  name: 'Defguard',
  uuid: 'uuid',
  url: 'https://vpn.example',
  deviceId: 7,
  proxyUrl: 'https://proxy.example',
  username: 'user',
  clientTrafficPolicy: ClientTrafficPolicy.none,
  enterpriseEnabled: true,
  pubKey: 'pubkey',
  mfaKeysStored: false,
  mfaContract: MfaContract.multiStep,
);

class _FakeVerification extends DeviceVerification {
  @override
  DeviceVerificationState build(int instanceId) => _pending('255138');

  int _restarts = 0;

  void renew(String code) => state = _pending(code);

  void end(DeviceVerificationState result) => state = result;

  @override
  Future<void> restart() async => _restarts++;

  static VerificationPending _pending(String code) => VerificationPending(
    code: code,
    codeValidUntil: clock.now().add(const Duration(seconds: 59)),
    period: const Duration(seconds: 60),
    expiresAt: clock.now().add(const Duration(hours: 1)),
  );
}

void main() {
  final provider = deviceVerificationProvider(1);

  Future<ProviderContainer> open(WidgetTester tester, {Size? size}) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = size ?? const Size(375, 812);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [provider.overrideWith(_FakeVerification.new)],
        child: const MaterialApp(
          home: DeviceVerificationScreen(instance: _instance),
        ),
      ),
    );
    await tester.pump();
    return ProviderScope.containerOf(
      tester.element(find.byType(DeviceVerificationScreen)),
    );
  }

  testWidgets('each digit has its own 40px box, 12px apart', (tester) async {
    await open(tester);
    final digits = find.descendant(
      of: find.byType(CodeRow),
      matching: find.byType(Text),
    );
    expect(tester.widgetList<Text>(digits).map((t) => t.data), [
      '2',
      '5',
      '5',
      '1',
      '3',
      '8',
    ]);
    final boxes = find.descendant(
      of: find.byType(CodeRow),
      matching: find.byType(Container),
    );
    final first = tester.getRect(boxes.at(0));
    final second = tester.getRect(boxes.at(1));
    expect(first.size, const Size(40, 40));
    expect(second.left - first.right, 12);
    expect(tester.getCenter(find.byType(CodeRow)).dx, 375 / 2);
  });

  testWidgets('the countdown ticks and follows a new code', (tester) async {
    final container = await open(tester);
    expect(find.text('59 sec'), findsOneWidget);
    await tester.pump(const Duration(seconds: 9));
    expect(find.text('50 sec'), findsOneWidget);

    (container.read(provider.notifier) as _FakeVerification).renew('999999');
    await tester.pump();
    expect(find.text('59 sec'), findsOneWidget);
    expect(find.text('9'), findsNWidgets(6));
  });

  testWidgets('the button copies the code', (tester) async {
    Object? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') copied = call.arguments;
        return null;
      },
    );
    final container = await open(tester);
    await tester.tap(find.text('Copy code to clipboard'));
    await tester.pump();

    expect(copied, {'text': '255138'});
    expect(
      container.read(toastManagerProvider)?.message,
      'Code copied to clipboard',
    );
    await tester.pump(const Duration(seconds: 6));
  });

  _FakeVerification fake(ProviderContainer container) =>
      container.read(provider.notifier) as _FakeVerification;

  testWidgets('fits a small screen', (tester) async {
    final container = await open(tester, size: const Size(320, 480));
    expect(tester.takeException(), isNull);

    fake(container).end(const VerificationResolved(.expired));
    await tester.pump();
    expect(tester.takeException(), isNull);
  });

  for (final (state, title, message, close, canRetry) in [
    (
      const VerificationResolved(.cancelled),
      'Verification stopped',
      'The verification process was stopped by your administrator. You can close this window.',
      'Close',
      false,
    ),
    (
      const VerificationResolved(.blocked),
      'Device blocked',
      deviceBlockedMessage,
      'Got it',
      false,
    ),
    (
      const VerificationResolved(.expired),
      'Verification expired',
      'The verification session has expired. Start the verification again.',
      'Close',
      true,
    ),
    for (final failure in [
      DeviceVerificationFailure.network,
      DeviceVerificationFailure.licenseRequired,
    ])
      (
        VerificationFailed(failure),
        'Verification failed',
        failure.userMessage,
        'Close',
        failure == DeviceVerificationFailure.network,
      ),
  ]) {
    testWidgets('shows "$title" with retry $canRetry', (tester) async {
      final container = await open(tester);
      fake(container).end(state);
      await tester.pump();

      expect(find.text('Device verification'), findsNothing);
      expect(find.text(title), findsOneWidget);
      expect(find.text(message), findsOneWidget);
      expect(find.text(close), findsOneWidget);
      expect(find.text('Try again'), canRetry ? findsOneWidget : findsNothing);
      if (canRetry) {
        await tester.tap(find.text('Try again'));
        expect(fake(container)._restarts, 1);
      }
    });
  }

  testWidgets('verified leaves the screen and replaces a visible toast', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [provider.overrideWith(_FakeVerification.new)],
        child: const MaterialApp(home: Text('home')),
      ),
    );
    final home = tester.element(find.text('home'));
    final navigator = Navigator.of(home)
      ..push(
        MaterialPageRoute<void>(
          builder: (_) => const DeviceVerificationScreen(instance: _instance),
        ),
      );
    await tester.pumpAndSettle();
    final container = ProviderScope.containerOf(home);
    container
        .read(toastManagerProvider.notifier)
        .show(message: 'Code copied to clipboard');
    navigator.push(
      DialogRoute<void>(context: home, builder: (_) => const Text('dialog')),
    );
    await tester.pumpAndSettle();

    fake(container).end(const VerificationResolved(.verified));
    await tester.pumpAndSettle();

    expect(find.text('home'), findsOneWidget);
    expect(find.text('dialog'), findsNothing);
    expect(find.byType(DeviceVerificationScreen), findsNothing);
    final toast = container.read(toastManagerProvider);
    expect(toast?.message, 'Instance successfully verified');
    expect(toast?.variant, ToastVariant.success);
    await tester.pump(const Duration(seconds: 6));
  });
}
