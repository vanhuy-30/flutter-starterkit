import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/core/configs/app_languages.dart';
import 'package:flutter_starter_kit/features/notifications/presentation/state/notifications_notifier.dart';
import 'package:flutter_starter_kit/features/settings/presentation/state/settings_providers.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/state/tasks_notifier.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_list_tile.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_bottom_sheet.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showThemeSheet(BuildContext context, WidgetRef ref) =>
    _showChoices<ThemeMode>(
      context: context,
      title: context.tr('select_theme'),
      selected: ref.read(themeNotifierProvider),
      onSelected: ref.read(themeNotifierProvider.notifier).setThemeMode,
      choices: {
        for (final mode in ThemeMode.values)
          mode: (
            label: context.tr(mode.labelKey),
            leading: Icon(switch (mode) {
              ThemeMode.system => Icons.brightness_auto_outlined,
              ThemeMode.light => Icons.light_mode_outlined,
              ThemeMode.dark => Icons.dark_mode_outlined,
            }),
          ),
      },
    );

Future<void> showLanguageSheet(BuildContext context, WidgetRef ref) =>
    _showChoices<Locale>(
      context: context,
      title: context.tr('select_language'),
      selected: context.locale,
      onSelected: (locale) async {
        // easy_localization also saves the choice.
        await context.setLocale(locale);
        // Loads content of the server in the new language.
        ref
          ..invalidate(tasksProvider)
          ..invalidate(notificationsProvider);
      },
      choices: {
        for (final language in appLanguages)
          language.locale: (
            label: language.name,
            leading: Image.asset(language.flagPath, width: 24, height: 24),
          ),
      },
    );

/// Applies the tapped choice and closes.
Future<void> _showChoices<T>({
  required BuildContext context,
  required String title,
  required T selected,
  required Map<T, ({String label, Widget leading})> choices,
  required Future<void> Function(T value) onSelected,
}) => showAppBottomSheet<void>(
  context: context,
  title: title,
  builder: (context) => ClipRRect(
    borderRadius: AppSizes.radiusMd,
    child: Column(
      children: [
        for (final MapEntry(key: value, value: choice) in choices.entries)
          AppListTile(
            title: choice.label,
            leading: choice.leading,
            selected: value == selected,
            trailing: value == selected
                ? Icon(Icons.check_rounded, color: context.colors.primary)
                : null,
            onTap: () async {
              if (value != selected) await onSelected(value);
              if (context.mounted) Navigator.of(context).pop();
            },
          ),
      ],
    ),
  ),
);

extension ThemeModeLabel on ThemeMode {
  /// Translation key of the name.
  String get labelKey => switch (this) {
    ThemeMode.system => 'system_mode',
    ThemeMode.light => 'light_mode',
    ThemeMode.dark => 'dark_mode',
  };
}
