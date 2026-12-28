import 'package:flutter/widget_previews.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile/open/widgets/dg_preview_wrapper.dart';
import 'package:mobile/theme/color.dart';
import 'package:mobile/theme/spacing.dart';
import 'package:mobile/theme/text.dart';

enum DgBadgeVariant { critical }

enum DgBadgeSize { small }

class DgBadge extends StatelessWidget {
  static const double _radius = 4;

  final String text;
  final DgBadgeVariant variant;
  final DgBadgeSize size;

  const DgBadge(
    this.text, {
    super.key,
    this.variant = .critical,
    this.size = .small,
  });

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = switch (variant) {
      .critical => (DgColor.bgCritical, DgColor.fgWhite100),
    };
    final (textStyle, padding) = switch (size) {
      .small => (
        DgText.bodyXxs500,
        const EdgeInsets.symmetric(horizontal: DgSpacing.xs, vertical: 1),
      ),
    };
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: background,
        borderRadius: .circular(_radius),
      ),
      child: Text(
        text,
        style: textStyle.copyWith(color: foreground),
        maxLines: 1,
        overflow: .ellipsis,
      ),
    );
  }
}

@Preview(name: 'Critical small', group: 'DgBadge')
Widget previewDgBadgeCriticalSmall() =>
    const DgPreviewWrapper(child: DgBadge('Device blocked'));
