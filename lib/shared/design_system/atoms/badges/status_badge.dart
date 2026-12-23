import 'package:flutter_starter_kit/shared/design_system/atoms/badges/badge_variant.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

/// State of something, such as "Paid" or "Failed".
class StatusBadge extends StatelessWidget {
  final String label;
  final BadgeVariant variant;
  final bool showIcon;

  const StatusBadge({
    super.key,
    required this.label,
    this.variant = BadgeVariant.primary,
    this.showIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: variant.container(context),
        shape: const StadiumBorder(),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            if (showIcon)
              Icon(variant.icon, size: 14, color: variant.color(context)),
            Text(
              label,
              style: context.text.labelSmall.tint(context.colors.onSurface),
            ),
          ],
        ),
      ),
    );
  }
}
