import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pinput/pinput.dart';

class OTPInputWidget extends StatelessWidget {
  final int length;
  final void Function(String)? onCompleted;
  final void Function(String)? onChanged;
  final FormFieldValidator<String>? validator;
  final bool obscureText;
  final bool autoFocus;
  final double fieldHeight;
  final double fieldWidth;
  final TextStyle? textStyle;
  final Color? backgroundColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;
  final Color? defaultBorderColor;
  final BorderRadiusGeometry? borderRadius;

  const OTPInputWidget({
    super.key,
    this.length = 6,
    this.onCompleted,
    this.onChanged,
    this.validator,
    this.obscureText = false,
    this.autoFocus = true,
    this.fieldHeight = 56,
    this.fieldWidth = 56,
    this.textStyle,
    this.backgroundColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.defaultBorderColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      height: fieldHeight,
      width: fieldWidth,
      textStyle:
          textStyle ??
          TextStyle(
            fontSize: 20,
            color: context.colors.onSurface,
            fontWeight: FontWeight.w600,
          ),
      decoration: BoxDecoration(
        color: backgroundColor ?? context.colors.surface,
        borderRadius: borderRadius ?? BorderRadius.circular(8),
        border: Border.all(color: defaultBorderColor ?? context.colors.outline),
      ),
    );

    return Pinput(
      length: length,
      onCompleted: onCompleted,
      onChanged: onChanged,
      validator: validator,
      obscureText: obscureText,
      autofocus: autoFocus,
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: defaultPinTheme.copyWith(
        decoration: defaultPinTheme.decoration!.copyWith(
          border: Border.all(
            color: focusedBorderColor ?? context.colors.primary,
          ),
        ),
      ),
      errorPinTheme: defaultPinTheme.copyWith(
        decoration: defaultPinTheme.decoration!.copyWith(
          border: Border.all(color: errorBorderColor ?? context.colors.error),
        ),
      ),
      showCursor: true,
    );
  }
}
