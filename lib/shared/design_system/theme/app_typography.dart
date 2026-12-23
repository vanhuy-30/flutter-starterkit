import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Text sizes of the app. Read them with `context.text`:
/// `Text('Title', style: context.text.titleLarge)`.
class AppTypography {
  AppTypography._();

  static TextTheme textTheme(ColorScheme colors) {
    TextStyle style(
      double size,
      FontWeight weight, {
      double height = 1.5,
      double spacing = 0,
      Color? color,
    }) => _font(
      TextStyle(
        fontSize: size,
        fontWeight: weight,
        height: height,
        letterSpacing: spacing,
        color: color ?? colors.onSurface,
      ),
    );

    return TextTheme(
      displayLarge: style(48, FontWeight.w700, height: 1.2, spacing: -1.2),
      displayMedium: style(40, FontWeight.w700, height: 1.2, spacing: -1),
      displaySmall: style(34, FontWeight.w700, height: 1.25, spacing: -0.8),
      headlineLarge: style(30, FontWeight.w700, height: 1.25, spacing: -0.6),
      headlineMedium: style(26, FontWeight.w700, height: 1.3, spacing: -0.5),
      headlineSmall: style(22, FontWeight.w700, height: 1.3, spacing: -0.3),
      titleLarge: style(19, FontWeight.w600, height: 1.35, spacing: -0.2),
      titleMedium: style(16, FontWeight.w600, height: 1.4),
      titleSmall: style(14, FontWeight.w600, height: 1.4),
      bodyLarge: style(16, FontWeight.w400),
      bodyMedium: style(14, FontWeight.w400),
      bodySmall: style(
        13,
        FontWeight.w400,
        height: 1.45,
        color: colors.onSurfaceVariant,
      ),
      labelLarge: style(15, FontWeight.w600, height: 1.35),
      labelMedium: style(13, FontWeight.w500, height: 1.35),
      labelSmall: style(12, FontWeight.w500, height: 1.35),
    );
  }

  /// Be Vietnam Pro, drawn for both Vietnamese and English.
  static TextStyle _font(TextStyle style) =>
      GoogleFonts.beVietnamPro(textStyle: style);
}

extension AppTextContext on BuildContext {
  TextTheme get text => Theme.of(this).textTheme;
}

extension AppTextStyleExtension on TextStyle? {
  /// Changes the weight. A plain `copyWith(fontWeight: …)` would only fake it,
  /// because Google Fonts loads each weight as a separate font.
  TextStyle weight(FontWeight weight) => AppTypography._font(
    (this ?? const TextStyle()).copyWith(fontWeight: weight),
  );

  TextStyle tint(Color color) =>
      (this ?? const TextStyle()).copyWith(color: color);
}
