import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

/// Icon on a card-colored square, with an optional dot for something new.
class AppIconButton extends StatelessWidget {
  final IconData icon;

  /// Read by screen readers and shown on a long press.
  final String tooltip;
  final VoidCallback? onPressed;
  final bool showDot;

  const AppIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.showDot = false,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      style: IconButton.styleFrom(
        fixedSize: const Size.square(48),
        backgroundColor: context.colors.surface,
        foregroundColor: context.colors.onSurface,
        shape: const RoundedRectangleBorder(borderRadius: AppSizes.radiusMd),
      ),
      icon: Badge(
        isLabelVisible: showDot,
        smallSize: 8,
        backgroundColor: context.colors.error,
        child: Icon(icon),
      ),
    );
  }
}
