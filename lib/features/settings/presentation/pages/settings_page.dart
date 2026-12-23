import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/core/configs/app_languages.dart';
import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';
import 'package:flutter_starter_kit/features/settings/presentation/state/settings_providers.dart';
import 'package:flutter_starter_kit/features/settings/presentation/widgets/language_dialog.dart';
import 'package:flutter_starter_kit/features/settings/presentation/widgets/settings_avatar.dart';
import 'package:flutter_starter_kit/features/settings/presentation/widgets/settings_card.dart';
import 'package:flutter_starter_kit/features/settings/presentation/widgets/theme_dialog.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_dialog.dart';
import 'package:material_ui/material_ui.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final confirmed = await AppDialog.showConfirmation(
      context: context,
      title: context.tr('logout'),
      message: context.tr('logout_confirmation'),
      confirmText: context.tr('logout'),
      isDestructive: true,
    );
    if (confirmed) {
      await ref.read(settingsNotifierProvider.notifier).logout();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final settings = ref.watch(settingsNotifierProvider);
    ref.listen(settingsNotifierProvider.select((state) => state.error), (
      _,
      error,
    ) {
      if (error != null) context.showSnackBar(error);
    });

    return Scaffold(
      appBar: AppBar(title: Text(context.tr('settings'))),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        children: [
          if (user != null)
            SettingsAvatar(
              name: user.name,
              email: user.email,
              avatarUrl: user.avatarUrl,
              onEditPressed: () =>
                  context.showSnackBar(context.tr('feature_coming_soon')),
            ),
          const SizedBox(height: 24),
          SettingsCard(
            title: context.tr('language'),
            subtitle: appLanguages
                .firstWhere((language) => language.locale == context.locale)
                .name,
            onTap: () => showDialog<void>(
              context: context,
              builder: (_) => const LanguageDialog(),
            ),
          ),
          const Divider(height: 1, indent: 16, endIndent: 16),
          SettingsCard(
            title: context.tr('theme'),
            subtitle: context.tr(ref.watch(themeNotifierProvider).labelKey),
            onTap: () => showDialog<void>(
              context: context,
              builder: (_) => const ThemeDialog(),
            ),
          ),
          const Divider(height: 1, indent: 16, endIndent: 16),
          SettingsCard(
            title: context.tr('logout'),
            enabled: !settings.isLoading,
            onTap: () => _confirmLogout(context, ref),
          ),
        ],
      ),
    );
  }
}
