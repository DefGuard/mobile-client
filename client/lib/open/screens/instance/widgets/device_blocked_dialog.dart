import 'package:material_ui/material_ui.dart';
import 'package:mobile/enterprise/device_verification/verification_error.dart';
import 'package:mobile/open/widgets/dg_button.dart';
import 'package:mobile/open/widgets/dg_dialog.dart';
import 'package:mobile/open/widgets/icons/dg_icon.dart';
import 'package:mobile/theme/color.dart';
import 'package:mobile/theme/spacing.dart';

Future<void> showDeviceBlockedDialog(BuildContext context) => showDialog<void>(
  context: context,
  useSafeArea: false,
  barrierColor: Colors.transparent,
  builder: (_) => const DeviceBlockedDialog(),
);

class DeviceBlockedDialog extends StatelessWidget {
  const DeviceBlockedDialog({super.key});

  @override
  Widget build(BuildContext context) {
    void close() => Navigator.of(context).pop();

    return DgDialog(
      onClose: close,
      children: [
        const DgIcon("dialog_warning", size: 40, color: DgColor.fgWhite100),
        const SizedBox(height: DgSpacing.xl2),
        const DgDialogTitle("Device blocked"),
        const DgDialogDescription(deviceBlockedMessage),
        DgButton(
          identifier: "device_blocked_close",
          text: "Close",
          style: .secondary,
          width: double.infinity,
          onTap: close,
        ),
      ],
    );
  }
}
