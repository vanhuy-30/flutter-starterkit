import 'package:material_ui/material_ui.dart';

class AppConstants {
  AppConstants._();

  // App-specific constants
  static const String appName = 'Flutter Starter Kit';
  static const String appVersion = '1.0.0';
  static const Duration requestTimeout = Duration(seconds: 30);

  // Localization constants
  static const String translationsPath = 'assets/translations';
  static const Locale fallbackLocale = Locale('en');

  // Storage keys
  static const String themeKey = 'theme_mode';
  static const String onboardingKey = 'onboarding_completed';
}
