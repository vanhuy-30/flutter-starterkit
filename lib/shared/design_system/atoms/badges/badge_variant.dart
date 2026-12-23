import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

enum BadgeVariant {
  primary(Icons.info_outline),
  secondary(Icons.more_horiz),
  success(Icons.check_circle_outline),
  warning(Icons.warning_amber_outlined),
  error(Icons.error_outline);

  final IconData icon;

  const BadgeVariant(this.icon);

  Color color(BuildContext context) => switch (this) {
    primary => context.colors.primary,
    secondary => context.colors.onSurfaceVariant,
    success => context.statusColors.success,
    warning => context.statusColors.warning,
    error => context.colors.error,
  };
}
