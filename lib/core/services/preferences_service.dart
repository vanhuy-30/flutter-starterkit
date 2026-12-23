import 'package:material_ui/material_ui.dart';
import 'package:flutter_starter_kit/core/configs/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static final PreferencesService _instance = PreferencesService._internal();

  factory PreferencesService() {
    return _instance;
  }

  PreferencesService._internal();

  SharedPreferences? _preferences;

  Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  // Theme management
  Future<void> setThemeMode(ThemeMode mode) async {
    await _preferences?.setString(AppConstants.themeKey, mode.name);
  }

  /// Follows the device until the user picks a theme.
  ThemeMode getThemeMode() {
    final name = _preferences?.getString(AppConstants.themeKey);
    return ThemeMode.values.asNameMap()[name] ?? ThemeMode.system;
  }

  // Onboarding management
  Future<void> setOnboardingCompleted(bool isCompleted) async {
    await _preferences?.setBool(AppConstants.onboardingKey, isCompleted);
  }

  bool getOnboardingCompleted() {
    return _preferences?.getBool(AppConstants.onboardingKey) ?? false;
  }

  // Generic string storage
  Future<void> setString(String key, String value) async {
    await _preferences?.setString(key, value);
  }

  String? getString(String key) {
    return _preferences?.getString(key);
  }
}
