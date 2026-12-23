import 'package:material_ui/material_ui.dart';

class AppSizes {
  AppSizes._();

  // Spacing
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;

  /// Space between the content of a page and the edge of the screen.
  static const double page = 20;

  /// Text and forms get hard to use when they are wider, such as on a tablet.
  static const double maxContentWidth = 560;

  // Corners. The larger the element, the rounder it is.
  static const BorderRadius radiusSm = BorderRadius.all(Radius.circular(8));
  static const BorderRadius radiusMd = BorderRadius.all(Radius.circular(14));
  static const BorderRadius radiusLg = BorderRadius.all(Radius.circular(20));
  static const BorderRadius radiusXl = BorderRadius.all(Radius.circular(28));

  // Controls
  static const double buttonHeight = 52;
  static const double buttonHeightSmall = 40;

  // Icons
  static const double iconSm = 16;
  static const double iconMd = 20;
  static const double iconLg = 24;
}
