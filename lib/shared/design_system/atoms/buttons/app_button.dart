import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Main button. Uses the primary color of the theme unless [color] is set.
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isDisabled;
  final Color? color;
  final Color? textColor;
  final double? width;
  final double? height;
  final double borderRadius;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isDisabled = false,
    this.color,
    this.textColor,
    this.width = double.infinity,
    this.height = 50,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: isDisabled ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? context.colors.primary,
          foregroundColor: textColor ?? context.colors.onPrimary,
          disabledBackgroundColor: context.colors.surfaceContainerHighest,
          disabledForegroundColor: context.colors.onSurfaceVariant,
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          elevation: 2,
        ),
        child: Text(text, textAlign: TextAlign.center),
      ),
    );
  }
}
