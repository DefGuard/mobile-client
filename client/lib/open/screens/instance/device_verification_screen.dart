import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile/data/db/database.dart';
import 'package:mobile/enterprise/device_verification/device_verification_controller.dart';
import 'package:mobile/enterprise/device_verification/verification_error.dart';
import 'package:mobile/open/widgets/code_row.dart';
import 'package:mobile/open/widgets/dg_app_bar.dart';
import 'package:mobile/open/widgets/dg_button.dart';
import 'package:mobile/open/widgets/dg_icon_button.dart';
import 'package:mobile/open/widgets/icons/dg_icon.dart';
import 'package:mobile/open/widgets/rive_asset_animation.dart';
import 'package:mobile/open/widgets/toaster/toast_manager.dart';
import 'package:mobile/theme/color.dart';
import 'package:mobile/theme/spacing.dart';
import 'package:mobile/theme/text.dart';

const _pendingAnimation = "assets/next/rive/verification_main.riv";
const _blockedAnimation = "assets/next/rive/verification_blocked.riv";
const _stoppedAnimation = "assets/next/rive/verification_canceled.riv";

class DeviceVerificationScreenData {
  final DefguardInstance instance;

  const DeviceVerificationScreenData({required this.instance});
}

class DeviceVerificationScreen extends HookConsumerWidget {
  final DefguardInstance instance;

  const DeviceVerificationScreen({super.key, required this.instance});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final verification = deviceVerificationProvider(instance.id);
    final state = ref.watch(verification);
    useOnAppLifecycleStateChange((_, current) {
      if (current == AppLifecycleState.resumed) {
        ref.read(verification.notifier).recheck();
      }
    });

    ref.listen(verification, (_, next) {
      if (next case VerificationResolved(outcome: .verified)) {
        final navigator = Navigator.of(context);
        final route = ModalRoute.of(context);
        // a dialog may be open above this screen
        navigator.popUntil((other) => other == route || other.isFirst);
        navigator.pop();
        ref.read(toastManagerProvider.notifier)
          // a visible toast would make the manager drop the new one
          ..remove()
          ..showSuccess(message: "Instance successfully verified");
      }
    });

    void close() => Navigator.of(context).pop();
    void retry() => unawaited(ref.read(verification.notifier).restart());

    final outcome = switch (state) {
      VerificationResolved(outcome: .blocked) => _OutcomeContent(
        asset: _blockedAnimation,
        title: "Device blocked",
        message: deviceBlockedMessage,
        closeLabel: "Got it",
        onClose: close,
      ),
      VerificationResolved(outcome: .cancelled) => _OutcomeContent(
        asset: _stoppedAnimation,
        title: "Verification stopped",
        message:
            "The verification process was stopped by your administrator. You can close this window.",
        onClose: close,
      ),
      VerificationResolved(outcome: .expired) => _OutcomeContent(
        asset: _stoppedAnimation,
        title: "Verification expired",
        message:
            "The verification session has expired. Start the verification again.",
        onClose: close,
        onRetry: retry,
      ),
      VerificationFailed(:final failure) => _OutcomeContent(
        asset: _stoppedAnimation,
        title: "Verification failed",
        message: failure.userMessage,
        onClose: close,
        onRetry: failure.canRetry ? retry : null,
      ),
      VerificationStarting() ||
      VerificationPending() ||
      VerificationResolved() => null,
    };

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: outcome != null
          ? null
          : DgAppBar(
              context: context,
              title: "Device verification",
              subtitle: instance.name,
              actionLeft: Semantics(
                identifier: "device_verification_cancel",
                child: DgIconButton(icon: "close", onTap: close),
              ),
            ),
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: DgColor.gradientPrimary),
        child: SizedBox.expand(
          child: switch (state) {
            VerificationPending() => _PendingContent(state),
            _ => outcome,
          },
        ),
      ),
    );
  }
}

class _OutcomeContent extends StatelessWidget {
  static const double _animationSize = 80;

  final String asset;
  final String title;
  final String message;
  final String closeLabel;
  final VoidCallback onClose;
  final VoidCallback? onRetry;

  const _OutcomeContent({
    required this.asset,
    required this.title,
    required this.message,
    required this.onClose,
    this.closeLabel = "Close",
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: const .only(bottom: DgSpacing.xl),
      child: Padding(
        padding: const .symmetric(horizontal: DgSpacing.xl),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: DgSpacing.xl6),
                    SizedBox.square(
                      dimension: _animationSize,
                      child: RiveAssetAnimation(asset),
                    ),
                    const SizedBox(height: DgSpacing.xl4),
                    Text(
                      title,
                      style: DgText.h4.copyWith(color: DgColor.fgWhite100),
                      textAlign: .center,
                    ),
                    const SizedBox(height: DgSpacing.sm),
                    Text(
                      message,
                      style: DgText.bodySm400.copyWith(
                        color: DgColor.fgWhite80,
                      ),
                      textAlign: .center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: DgSpacing.xl),
            if (onRetry != null) ...[
              DgButton(
                identifier: "device_verification_retry",
                text: "Try again",
                width: double.infinity,
                onTap: onRetry,
              ),
              const SizedBox(height: DgSpacing.md),
            ],
            DgButton(
              identifier: "device_verification_close",
              text: closeLabel,
              style: .secondary,
              width: double.infinity,
              onTap: onClose,
            ),
          ],
        ),
      ),
    );
  }
}

class _PendingContent extends ConsumerWidget {
  static const double _minAnimationHeight = 200;

  final VerificationPending pending;

  const _PendingContent(this.pending);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Future<void> copyCode() async {
      final toaster = ref.read(toastManagerProvider.notifier);
      try {
        await Clipboard.setData(ClipboardData(text: pending.code));
        toaster.show(message: "Code copied to clipboard");
      } on PlatformException catch (e, st) {
        toaster.showError(
          message: "Could not copy the code.",
          logMessage: "Failed to copy the device verification code",
          error: e,
          stackTrace: st,
        );
      }
    }

    return SafeArea(
      minimum: const .only(bottom: DgSpacing.xl),
      child: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              children: [
                const Expanded(
                  child: SizedBox(
                    width: double.infinity,
                    height: _minAnimationHeight,
                    child: RiveAssetAnimation(_pendingAnimation),
                  ),
                ),
                const SizedBox(height: DgSpacing.xl),
                Padding(
                  padding: const .symmetric(horizontal: DgSpacing.xl),
                  child: Column(
                    children: [
                      Text(
                        "Your administrator may ask you to verify this device. When requested, read the code below or send it to your administrator.",
                        style: DgText.bodySm400.copyWith(
                          color: DgColor.fgWhite80,
                        ),
                        textAlign: .center,
                      ),
                      const SizedBox(height: DgSpacing.xl2),
                      Semantics(
                        identifier: "device_verification_code",
                        child: CodeRow(code: pending.code),
                      ),
                      const SizedBox(height: DgSpacing.xl2),
                      const Divider(height: 1, color: DgColor.borderMuted),
                      const SizedBox(height: DgSpacing.xl2),
                      _CodeCountdown(validUntil: pending.codeValidUntil),
                      const SizedBox(height: DgSpacing.xl4),
                      DgButton(
                        identifier: "device_verification_copy",
                        text: "Copy code to clipboard",
                        style: .secondary,
                        width: double.infinity,
                        onTap: copyCode,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CodeCountdown extends HookWidget {
  final DateTime validUntil;

  const _CodeCountdown({required this.validUntil});

  int get _secondsLeft {
    final left = validUntil.difference(clock.now());
    return left.isNegative
        ? 0
        : (left.inMilliseconds / Duration.millisecondsPerSecond).ceil();
  }

  @override
  Widget build(BuildContext context) {
    final tick = useState(0);
    useEffect(() {
      final timer = Timer.periodic(
        const Duration(seconds: 1),
        (_) => tick.value++,
      );
      return timer.cancel;
    }, const []);

    return FittedBox(
      fit: .scaleDown,
      child: Row(
        children: [
          const DgIcon("time", size: 16, color: DgColor.fgWhite60),
          const SizedBox(width: DgSpacing.sm),
          Text(
            "Code refreshes in:",
            style: DgText.bodyXs400.copyWith(color: DgColor.fgWhite60),
          ),
          const SizedBox(width: DgSpacing.xs),
          Text(
            "$_secondsLeft sec",
            style: DgText.bodyXs500.copyWith(color: DgColor.fgWhite100),
          ),
        ],
      ),
    );
  }
}
