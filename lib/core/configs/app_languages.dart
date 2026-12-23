import 'dart:ui';

import 'package:flutter_starter_kit/shared/assets/icons.dart';

/// Language the user can choose in the settings.
class AppLanguage {
  final Locale locale;

  /// Name in the language itself, so everybody recognizes their own.
  final String name;
  final String flagPath;

  const AppLanguage({
    required this.locale,
    required this.name,
    required this.flagPath,
  });
}

/// To add a language, add it here and create its file in assets/translations.
const appLanguages = [
  AppLanguage(locale: Locale('en'), name: 'English', flagPath: englandFlag),
  AppLanguage(locale: Locale('vi'), name: 'Tiếng Việt', flagPath: vietnamFlag),
];
