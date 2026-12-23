import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/features/settings/presentation/state/settings_providers.dart';
import 'package:flutter_starter_kit/features/settings/presentation/widgets/choice_dialog.dart';
import 'package:material_ui/material_ui.dart';

class ThemeDialog extends ConsumerWidget {
  const ThemeDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ChoiceDialog<ThemeMode>(
      title: context.tr('select_theme'),
      selected: ref.watch(themeNotifierProvider),
      onSelected: ref.read(themeNotifierProvider.notifier).setThemeMode,
      choices: [
        for (final mode in ThemeMode.values)
          Choice(
            value: mode,
            label: context.tr(mode.labelKey),
            leading: Icon(switch (mode) {
              ThemeMode.system => Icons.brightness_auto,
              ThemeMode.light => Icons.light_mode,
              ThemeMode.dark => Icons.dark_mode,
            }),
          ),
      ],
    );
  }
}

extension ThemeModeLabel on ThemeMode {
  String get labelKey => switch (this) {
    ThemeMode.system => 'system_mode',
    ThemeMode.light => 'light_mode',
    ThemeMode.dark => 'dark_mode',
  };
}
