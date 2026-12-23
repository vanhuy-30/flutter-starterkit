import 'dart:math';

import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pinput/pinput.dart';

/// Boxes for a code that the user receives, one per digit.
class OTPInputWidget extends StatelessWidget {
  static const double _spacing = 8;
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
    this.fieldWidth = 48,
    this.textStyle,
    this.backgroundColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.defaultBorderColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final available =
            (constraints.maxWidth - _spacing * (length - 1)) / length;
        return _buildFields(context, min(fieldWidth, available));
      },
    );
  }

  Widget _buildFields(BuildContext context, double width) {
    final defaultPinTheme = PinTheme(
      height: fieldHeight,
      width: width,
      textStyle: textStyle ?? context.text.headlineSmall,
      decoration: BoxDecoration(
        color: backgroundColor ?? context.colors.surface,
        borderRadius: borderRadius ?? AppSizes.radiusMd,
        border: Border.all(color: defaultBorderColor ?? context.colors.outline),
      ),
    );

    return Pinput(
      length: length,
      separatorBuilder: (_) => const SizedBox(width: _spacing),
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
            width: 2,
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
