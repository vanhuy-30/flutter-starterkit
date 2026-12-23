import 'package:material_ui/material_ui.dart';

/// Colors of the light and dark theme.
///
/// Widgets do not use these directly. They read the color of the active theme
/// with `context.colors` or `context.statusColors`.
class AppColors {
  AppColors._();

  static const light = ColorScheme.light(
    primary: Color(0xFF006CF7),
    onPrimary: Colors.white,
    secondary: Color(0xFF006CF7),
    onSecondary: Colors.white,
    surface: Colors.white,
    onSurface: Color(0xFF1F2029),
    onSurfaceVariant: Color(0xFF666666),
    surfaceContainerHighest: Color(0xFFEFF1F5),
    outline: Color(0xFFBDBDBD),
    outlineVariant: Color(0xFFE0E0E0),
    error: Color(0xFFC62828),
    onError: Colors.white,
  );

  static const dark = ColorScheme.dark(
    primary: Color(0xFF7AB2FF),
    onPrimary: Color(0xFF00264F),
    secondary: Color(0xFF7AB2FF),
    onSecondary: Color(0xFF00264F),
    surface: Color(0xFF1E1E1E),
    onSurface: Color(0xFFF5F5F5),
    onSurfaceVariant: Color(0xFFB3B3B3),
    surfaceContainerHighest: Color(0xFF333333),
    outline: Color(0xFF6B6B6B),
    outlineVariant: Color(0xFF444444),
    error: Color(0xFFFF8A80),
    onError: Color(0xFF4A0505),
  );

  /// Page background. The dark splash screen uses the same color.
  static const lightBackground = Colors.white;
  static const darkBackground = Color(0xFF121212);
}

/// Status colors that [ColorScheme] does not have.
@immutable
class StatusColors extends ThemeExtension<StatusColors> {
  final Color success;
  final Color onSuccess;
  final Color warning;

  const StatusColors({
    required this.success,
    required this.onSuccess,
    required this.warning,
  });

  static const light = StatusColors(
    success: Color(0xFF2E7D32),
    onSuccess: Colors.white,
    warning: Color(0xFF9A5B00),
  );

  static const dark = StatusColors(
    success: Color(0xFF81C995),
    onSuccess: Color(0xFF00260C),
    warning: Color(0xFFFFB74D),
  );

  @override
  StatusColors copyWith({Color? success, Color? onSuccess, Color? warning}) {
    return StatusColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      warning: warning ?? this.warning,
    );
  }

  @override
  StatusColors lerp(StatusColors? other, double t) {
    if (other == null) return this;
    return StatusColors(
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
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
