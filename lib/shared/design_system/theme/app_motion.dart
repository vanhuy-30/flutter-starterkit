import 'package:material_ui/material_ui.dart';

/// Durations and curves of the app.
class AppMotion {
  AppMotion._();

  static const fast = Duration(milliseconds: 180);
  static const medium = Duration(milliseconds: 320);
  static const slow = Duration(milliseconds: 900);

  static const curve = Curves.easeOutCubic;

  /// Zero when the user turned animations off in the device settings.
  static Duration of(BuildContext context, Duration duration) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;
}
