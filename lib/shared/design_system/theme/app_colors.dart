import 'package:flutter_starter_kit/shared/design_system/theme/app_brand.dart';
import 'package:material_ui/material_ui.dart';

/// Neutral colors of the light and dark theme, combined with an [AppBrand].
///
/// Widgets do not use these directly. They read the color of the active theme
/// with `context.colors` or `context.statusColors`.
class AppColors {
  AppColors._();

  /// Page background. The splash screen in `pubspec.yaml` uses the same colors.
  static const lightBackground = Color(0xFFF4F6FA);
  static const darkBackground = Color(0xFF10141C);

  static ColorScheme light(BrandTones brand) => ColorScheme.light(
    primary: brand.primary,
    onPrimary: brand.onPrimary,
    primaryContainer: brand.container,
    onPrimaryContainer: brand.onContainer,
    secondary: brand.primary,
    onSecondary: brand.onPrimary,
    secondaryContainer: brand.container,
    onSecondaryContainer: brand.onContainer,
    tertiary: brand.accent,
    onTertiary: const Color(0xFF141B2B),
    surface: const Color(0xFFFFFFFF),
    onSurface: const Color(0xFF141B2B),
    onSurfaceVariant: const Color(0xFF566078),
    surfaceContainerLowest: const Color(0xFFFFFFFF),
    surfaceContainerLow: const Color(0xFFFFFFFF),
    surfaceContainer: const Color(0xFFFFFFFF),
    surfaceContainerHigh: const Color(0xFFFFFFFF),
    surfaceContainerHighest: const Color(0xFFE8ECF3),
    outline: const Color(0xFF858FA3),
    outlineVariant: const Color(0xFFDDE3EC),
    error: const Color(0xFFC4302B),
    onError: const Color(0xFFFFFFFF),
    errorContainer: const Color(0xFFFBE4E2),
    onErrorContainer: const Color(0xFF7A1714),
    inverseSurface: const Color(0xFF1F2738),
    onInverseSurface: const Color(0xFFF4F6FA),
    inversePrimary: brand.container,
    surfaceTint: Colors.transparent,
  );

  static ColorScheme dark(BrandTones brand) => ColorScheme.dark(
    primary: brand.primary,
    onPrimary: brand.onPrimary,
    primaryContainer: brand.container,
    onPrimaryContainer: brand.onContainer,
    secondary: brand.primary,
    onSecondary: brand.onPrimary,
    secondaryContainer: brand.container,
    onSecondaryContainer: brand.onContainer,
    tertiary: brand.accent,
    onTertiary: const Color(0xFF141B2B),
    surface: const Color(0xFF1A202B),
    onSurface: const Color(0xFFEDF0F6),
    onSurfaceVariant: const Color(0xFFA9B3C6),
    surfaceContainerLowest: const Color(0xFF10141C),
    surfaceContainerLow: const Color(0xFF1A202B),
    surfaceContainer: const Color(0xFF1A202B),
    surfaceContainerHigh: const Color(0xFF212835),
    surfaceContainerHighest: const Color(0xFF2B3342),
    outline: const Color(0xFF6C778C),
    outlineVariant: const Color(0xFF2E3747),
    error: const Color(0xFFFFB0A8),
    onError: const Color(0xFF5C0B08),
    errorContainer: const Color(0xFF6E211D),
    onErrorContainer: const Color(0xFFFFDAD6),
    inverseSurface: const Color(0xFFEDF0F6),
    onInverseSurface: const Color(0xFF141B2B),
    inversePrimary: brand.container,
    surfaceTint: Colors.transparent,
  );
}

/// Status colors that [ColorScheme] does not have.
@immutable
class StatusColors extends ThemeExtension<StatusColors> {
  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color warning;
  final Color warningContainer;

  const StatusColors({
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.warning,
    required this.warningContainer,
  });

  static const light = StatusColors(
    success: Color(0xFF17734A),
    onSuccess: Colors.white,
    successContainer: Color(0xFFDCF2E6),
    warning: Color(0xFF875300),
    warningContainer: Color(0xFFFCEBCB),
  );

  static const dark = StatusColors(
    success: Color(0xFF82D8A7),
    onSuccess: Color(0xFF00331C),
    successContainer: Color(0xFF15402B),
    warning: Color(0xFFF7C56E),
    warningContainer: Color(0xFF473309),
  );

  @override
  StatusColors copyWith({
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? warning,
    Color? warningContainer,
  }) {
    return StatusColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      warning: warning ?? this.warning,
      warningContainer: warningContainer ?? this.warningContainer,
    );
  }

  @override
  StatusColors lerp(StatusColors? other, double t) {
    if (other == null) return this;
    return StatusColors(
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
    );
  }
}

extension ThemeColorsExtension on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;

  StatusColors get statusColors =>
      Theme.of(this).extension<StatusColors>() ??
      (Theme.of(this).brightness == Brightness.dark
          ? StatusColors.dark
          : StatusColors.light);
}
