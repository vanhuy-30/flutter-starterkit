import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/app/providers/core_providers.dart';
import 'package:material_ui/material_ui.dart';

/// Light, dark or the theme of the device.
class ThemeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ref.watch(preferencesServiceProvider).getThemeMode();

  Future<void> setThemeMode(ThemeMode mode) async {
    await ref.read(preferencesServiceProvider).setThemeMode(mode);
    state = mode;
  }
}

final themeNotifierProvider = NotifierProvider<ThemeNotifier, ThemeMode>(
  ThemeNotifier.new,
);
