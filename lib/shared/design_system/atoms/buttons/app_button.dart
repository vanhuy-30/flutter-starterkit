import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

enum AppButtonVariant {
  /// The main action of a page. Use one per page.
  primary,

  /// An action next to the main one.
  tonal,
  outlined,

  /// Deletes or ends something.
  destructive,
}

/// Button as wide as its parent, unless [expanded] is false.
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;

  /// Shows a spinner and ignores taps.
  final bool isLoading;
  final bool isDisabled;
  final bool expanded;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.isDisabled = false,
    this.expanded = true,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final onPressed = isDisabled || isLoading ? null : this.onPressed;
    final child = _Label(text: text, icon: icon, isLoading: isLoading);

    ButtonStyle filled(Color background, Color foreground) =>
        FilledButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          // Keeps its color while loading, so it does not look disabled.
          disabledBackgroundColor: isLoading ? background : null,
          disabledForegroundColor: isLoading ? foreground : null,
        );

    final button = switch (variant) {
      AppButtonVariant.primary => FilledButton(
        onPressed: onPressed,
        style: filled(colors.primary, colors.onPrimary),
        child: child,
      ),
      AppButtonVariant.tonal => FilledButton(
        onPressed: onPressed,
        style: filled(colors.primaryContainer, colors.onPrimaryContainer),
        child: child,
      ),
      AppButtonVariant.destructive => FilledButton(
        onPressed: onPressed,
        style: filled(colors.errorContainer, colors.onErrorContainer),
        child: child,
      ),
      AppButtonVariant.outlined => OutlinedButton(
        onPressed: onPressed,
        child: child,
      ),
    };
    return expanded ? SizedBox(width: double.infinity, child: button) : button;
  }
}

class _Label extends StatelessWidget {
  final String text;
  final IconData? icon;
  final bool isLoading;

  const _Label({
    required this.text,
    required this.icon,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final label = Text(text, textAlign: TextAlign.center);
    if (icon == null && !isLoading) return label;

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: AppSizes.sm,
      children: [
        if (isLoading)
          SizedBox.square(
            dimension: AppSizes.iconSm,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: DefaultTextStyle.of(context).style.color,
            ),
          )
        else
          Icon(icon, size: AppSizes.iconMd),
        Flexible(child: label),
      ],
    );
  }
}
