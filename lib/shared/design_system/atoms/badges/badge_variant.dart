import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

enum BadgeVariant {
  primary(Icons.info_outline_rounded),
  secondary(Icons.more_horiz_rounded),
  success(Icons.check_circle_outline_rounded),
  warning(Icons.warning_amber_rounded),
  error(Icons.error_outline_rounded);

  final IconData icon;

  const BadgeVariant(this.icon);

  /// Strong color, for text and icons.
  Color color(BuildContext context) => switch (this) {
    primary => context.colors.primary,
    secondary => context.colors.onSurfaceVariant,
    success => context.statusColors.success,
    warning => context.statusColors.warning,
    error => context.colors.error,
  };

  /// Soft color, for the background behind [color].
  Color container(BuildContext context) => switch (this) {
    primary => context.colors.primaryContainer,
    secondary => context.colors.surfaceContainerHighest,
    success => context.statusColors.successContainer,
    warning => context.statusColors.warningContainer,
    error => context.colors.errorContainer,
  };
}
