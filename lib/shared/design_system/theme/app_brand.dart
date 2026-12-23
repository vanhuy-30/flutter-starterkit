import 'package:material_ui/material_ui.dart';

/// The brand of your app. Change this line to recolor every page, component
/// and illustration, or add your own [AppBrand].
const appBrand = AppBrand.blue;

/// The part of the palette that differs from app to app.
///
/// Everything else (backgrounds, text, borders, status colors) is neutral and
/// goes with any brand. `app_brand_test.dart` checks that text stays readable
/// on each of [values], in both themes.
@immutable
class AppBrand {
  final BrandTones light;
  final BrandTones dark;

  const AppBrand({required this.light, required this.dark});

  static const values = {
    'blue': blue,
    'emerald': emerald,
    'violet': violet,
    'orange': orange,
    'rose': rose,
  };

  static const blue = AppBrand(
    light: BrandTones(
      primary: Color(0xFF1D5BD8),
      onPrimary: Color(0xFFFFFFFF),
      container: Color(0xFFDCE7FD),
      onContainer: Color(0xFF0F327A),
      accent: Color(0xFFFFB93D),
    ),
    dark: BrandTones(
      primary: Color(0xFF9DBEFF),
      onPrimary: Color(0xFF0A2A66),
      container: Color(0xFF1E3F85),
      onContainer: Color(0xFFDCE7FD),
      accent: Color(0xFFFFC65C),
    ),
  );

  static const emerald = AppBrand(
    light: BrandTones(
      primary: Color(0xFF0B7A5B),
      onPrimary: Color(0xFFFFFFFF),
      container: Color(0xFFD3F1E5),
      onContainer: Color(0xFF064534),
      accent: Color(0xFFFFC145),
    ),
    dark: BrandTones(
      primary: Color(0xFF6FD6B2),
      onPrimary: Color(0xFF00382A),
      container: Color(0xFF0E5440),
      onContainer: Color(0xFFD3F1E5),
      accent: Color(0xFFFFCD69),
    ),
  );

  static const violet = AppBrand(
    light: BrandTones(
      primary: Color(0xFF6D45D9),
      onPrimary: Color(0xFFFFFFFF),
      container: Color(0xFFE8E0FC),
      onContainer: Color(0xFF3A1F86),
      accent: Color(0xFFFF9F6B),
    ),
    dark: BrandTones(
      primary: Color(0xFFC0A9FF),
      onPrimary: Color(0xFF2F1573),
      container: Color(0xFF4A2FA0),
      onContainer: Color(0xFFE8E0FC),
      accent: Color(0xFFFFB48A),
    ),
  );

  static const orange = AppBrand(
    light: BrandTones(
      primary: Color(0xFFB84A0E),
      onPrimary: Color(0xFFFFFFFF),
      container: Color(0xFFFCE3D4),
      onContainer: Color(0xFF6B2806),
      accent: Color(0xFF3FA7A0),
    ),
    dark: BrandTones(
      primary: Color(0xFFFFB48A),
      onPrimary: Color(0xFF4F1D02),
      container: Color(0xFF7A330D),
      onContainer: Color(0xFFFCE3D4),
      accent: Color(0xFF6CC9C2),
    ),
  );

  static const rose = AppBrand(
    light: BrandTones(
      primary: Color(0xFFC72C5B),
      onPrimary: Color(0xFFFFFFFF),
      container: Color(0xFFFBDDE6),
      onContainer: Color(0xFF74112F),
      accent: Color(0xFFFFB93D),
    ),
    dark: BrandTones(
      primary: Color(0xFFFF9FBB),
      onPrimary: Color(0xFF5A0A25),
      container: Color(0xFF861D40),
      onContainer: Color(0xFFFBDDE6),
      accent: Color(0xFFFFC65C),
    ),
  );
}

@immutable
class BrandTones {
  /// Buttons, links and whatever is selected.
  final Color primary;
  final Color onPrimary;

  /// Soft version of [primary], for icons, tags and selected rows.
  final Color container;
  final Color onContainer;

  /// Second color of the illustrations. Too bright for text.
  final Color accent;

  const BrandTones({
    required this.primary,
    required this.onPrimary,
    required this.container,
    required this.onContainer,
    required this.accent,
  });
}
