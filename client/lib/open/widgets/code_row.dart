import 'package:flutter/widget_previews.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile/open/widgets/dg_preview_wrapper.dart';
import 'package:mobile/theme/color.dart';
import 'package:mobile/theme/spacing.dart';
import 'package:mobile/theme/text.dart';

class CodeRow extends StatelessWidget {
  final String code;

  const CodeRow({super.key, required this.code});

  @override
  Widget build(BuildContext context) {
    final digits = code.split('');
    return Semantics(
      // spaces make screen readers say digits instead of one large number
      label: digits.join(' '),
      excludeSemantics: true,
      child: FittedBox(
        fit: .scaleDown,
        child: Row(
          mainAxisSize: .min,
          spacing: DgSpacing.md,
          children: [for (final digit in digits) _DigitBox(digit)],
        ),
      ),
    );
  }
}

class _DigitBox extends StatelessWidget {
  static const double _size = 40;
  static const double _radius = 8;
  static const double _maxTextScale = 1.4;

  final String digit;

  const _DigitBox(this.digit);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _size,
      height: _size,
      alignment: .center,
      decoration: const BoxDecoration(
        color: DgColor.bgWhite100,
        borderRadius: .all(.circular(_radius)),
      ),
      child: Text(
        digit,
        style: DgText.h5.copyWith(color: DgColor.fgAction),
        textScaler: MediaQuery.textScalerOf(
          context,
        ).clamp(maxScaleFactor: _maxTextScale),
      ),
    );
  }
}

@Preview(name: 'Code row', group: 'Device verification')
Widget previewCodeRow() =>
    const DgPreviewWrapper(child: CodeRow(code: '255138'));
