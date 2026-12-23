import 'package:flutter_starter_kit/shared/design_system/atoms/badges/badge_variant.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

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
    final color = variant.color(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showIcon) ...[
            Icon(variant.icon, size: 12, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: context.colors.onSurface,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
