// lib/services/preferences_service.dart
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

  // Dark Mode management
  Future<void> setDarkMode(bool isDarkMode) async {
    await _preferences?.setBool(AppConstants.themeKey, isDarkMode);
  }

  bool getDarkMode() {
    return _preferences?.getBool(AppConstants.themeKey) ?? false;
  }

  // Locale management
  Future<void> setLocale(Locale locale) async {
    await _preferences?.setString(AppConstants.localeKey, locale.languageCode);
  }

  Locale? getLocale() {
    final languageCode = _preferences?.getString(AppConstants.localeKey);
    if (languageCode != null) {
      return Locale(languageCode);
    }
    return null;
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
