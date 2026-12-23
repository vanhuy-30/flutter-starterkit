import 'package:flutter_starter_kit/shared/design_system/atoms/badges/badge_variant.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

/// Count in a pill, such as the number of unread messages. Hidden at zero.
class CounterBadge extends StatelessWidget {
  final int count;
  final int maxCount;
  final BadgeVariant variant;

  const CounterBadge({
    super.key,
    required this.count,
    this.maxCount = 99,
    this.variant = BadgeVariant.error,
  });

  @override
  Widget build(BuildContext context) {
    if (count <= 0) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: variant.color(context),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        count > maxCount ? '$maxCount+' : '$count',
        style: context.text.labelSmall
            .weight(FontWeight.w600)
            .tint(context.colors.surface),
      ),
    );
  }
}
