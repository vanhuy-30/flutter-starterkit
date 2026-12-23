import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

/// Short label, filled or with [outlined] only the border.
class AppTag extends StatelessWidget {
  final String text;
  final IconData? icon;
  final bool outlined;

  const AppTag({
    super.key,
    required this.text,
    this.icon,
    this.outlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = outlined ? colors.onSurface : colors.onPrimaryContainer;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: outlined ? null : colors.primaryContainer,
        border: outlined ? Border.all(color: colors.outline) : null,
        borderRadius: AppSizes.radiusSm,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          if (icon != null) Icon(icon, size: AppSizes.iconSm, color: color),
          Text(text, style: context.text.labelMedium.tint(color)),
        ],
      ),
    );
  }
}
