import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/core/configs/app_languages.dart';
import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:flutter_starter_kit/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';
import 'package:flutter_starter_kit/features/settings/presentation/state/settings_providers.dart';
import 'package:flutter_starter_kit/features/settings/presentation/widgets/choice_sheets.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/avatar_images/app_circular_avatar.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_card.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_dialog.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_list_tile.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_page_body.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Profile tab: the user, their preferences and information about the app.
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
    final isLoggingOut = ref.watch(settingsNotifierProvider).isLoading;
    ref.listen(settingsNotifierProvider.select((state) => state.error), (
      _,
      error,
    ) {
      if (error != null) context.showSnackBar(error);
    });

    return Scaffold(
      body: AppPageBody(
        padding: const EdgeInsets.all(AppSizes.page),
        children: [
          Text(context.tr('profile'), style: context.text.headlineMedium),
          const SizedBox(height: AppSizes.md),
          if (user != null) _UserCard(user: user),
          _SectionTitle(context.tr('settings')),
          AppCard.list(
            children: [
              AppListTile(
                icon: Icons.translate_rounded,
                title: context.tr('language'),
                value: appLanguages
                    .firstWhere((language) => language.locale == context.locale)
                    .name,
                showArrow: true,
                onTap: () => showLanguageSheet(context, ref),
              ),
              AppListTile(
                icon: Icons.contrast_rounded,
                title: context.tr('theme'),
                value: context.tr(ref.watch(themeNotifierProvider).labelKey),
                showArrow: true,
                onTap: () => showThemeSheet(context, ref),
              ),
              AppListTile(
                icon: Icons.notifications_none_rounded,
                title: context.tr('notifications'),
                showArrow: true,
                onTap: () => context.push(Routes.notifications),
              ),
            ],
          ),
          _SectionTitle(context.tr('account')),
          AppCard.list(
            children: [
              // Hide this for users without a password, such as those who
              // signed in with Google.
              AppListTile(
                icon: Icons.lock_outline_rounded,
                title: context.tr('change_password'),
                showArrow: true,
                onTap: () => context.push(Routes.changePassword),
              ),
              // The App Store and Google Play require this in apps that let
              // users create an account.
              AppListTile(
                icon: Icons.person_remove_outlined,
                title: context.tr('delete_account'),
                showArrow: true,
                onTap: () => context.push(Routes.deleteAccount),
              ),
            ],
          ),
          _SectionTitle(context.tr('information')),
          AppCard.list(
            children: [
              AppListTile(
                icon: Icons.info_outline_rounded,
                title: context.tr('about'),
                showArrow: true,
                onTap: () => context.push(Routes.about),
              ),
              AppListTile(
                icon: Icons.description_outlined,
                title: context.tr('terms_and_conditions'),
                showArrow: true,
                onTap: () => context.push(Routes.terms),
              ),
              AppListTile(
                icon: Icons.shield_outlined,
                title: context.tr('privacy_policy'),
                showArrow: true,
                onTap: () => context.push(Routes.privacy),
              ),
              if (kDebugMode)
                AppListTile(
                  icon: Icons.widgets_outlined,
                  title: 'Components',
                  subtitle: 'Only in debug builds',
                  showArrow: true,
                  onTap: () => context.push(Routes.components),
                ),
            ],
          ),
          const SizedBox(height: AppSizes.lg),
          AppCard.list(
            children: [
              AppListTile(
                icon: Icons.logout_rounded,
                title: context.tr('logout'),
                isDestructive: true,
                enabled: !isLoggingOut,
                onTap: () => _confirmLogout(context, ref),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _UserCard extends StatelessWidget {
  final UserEntity user;

  const _UserCard({required this.user});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => context.push(Routes.editProfile),
      child: Row(
        children: [
          AppCircularAvatar(
            name: user.name,
            networkImageUrl: user.avatarUrl,
            size: 64,
          ),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user.name, style: context.text.titleLarge),
                Text(user.email, style: context.text.bodySmall),
              ],
            ),
          ),
          Icon(
            Icons.edit_outlined,
            size: AppSizes.iconMd,
            color: context.colors.onSurfaceVariant,
            semanticLabel: context.tr('edit_profile'),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, AppSizes.lg, 4, 10),
      child: Semantics(
        header: true,
        child: Text(text, style: context.text.titleMedium),
      ),
    );
  }
}
