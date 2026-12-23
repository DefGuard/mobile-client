import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile/enterprise/device_verification/device_status.dart';
import 'package:mobile/enterprise/device_verification/device_verification_controller.dart';
import 'package:mobile/open/riverpod/router/router.dart';
import 'package:mobile/open/screens/instance/widgets/device_blocked_dialog.dart';
import 'package:mobile/router/routes.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'blocked_device_notice.g.dart';

/// Tells the user once that an instance started blocking this device. Blocks
/// known at startup are left to the instance screen.
@Riverpod(keepAlive: true)
void blockedDeviceNotice(Ref ref) {
  final router = ref.watch(routerProvider);
  var isOpen = false;

  Future<void> open() async {
    if (isOpen) return;
    isOpen = true;
    try {
      await _splashLeft(router);
      final context = router.routerDelegate.navigatorKey.currentContext;
      if (!ref.mounted || context == null || !context.mounted) return;
      await showDeviceBlockedDialog(context);
    } finally {
      isOpen = false;
    }
  }

  ref.listen(blockedInstanceIdsProvider, (previous, next) {
    final before = previous?.value;
    final now = next.value;
    if (before == null || now == null) return;
    // the verification screen reports a block of its own instance
    final unreported = now
        .difference(before)
        .where((id) => !ref.read(deviceVerificationProvider(id).exists));
    if (unreported.isNotEmpty) unawaited(open());
  });
}

/// The splash redirect would take a dialog opened above it away.
Future<void> _splashLeft(GoRouter router) async {
  final delegate = router.routerDelegate;
  bool isOnSplash() =>
      delegate.currentConfiguration.uri.path == const AppSplashRoute().location;
  if (!isOnSplash()) return;

  final left = Completer<void>();
  void check() {
    if (isOnSplash() || left.isCompleted) return;
    delegate.removeListener(check);
    left.complete();
  }

  delegate.addListener(check);
  await left.future;
  // the navigator still holds the splash route until it rebuilds
  await WidgetsBinding.instance.endOfFrame;
}
