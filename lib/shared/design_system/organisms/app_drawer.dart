import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_icon.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/avatar_images/app_circular_avatar.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/badges/counter_badge.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_list_tile.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Navigation drawer with the user on top and logout at the bottom.
class AppDrawer extends StatelessWidget {
  final String userName;
  final String? userEmail;
  final String? avatarUrl;
  final List<AppDrawerItem> items;
  final VoidCallback? onProfileTap;
  final VoidCallback? onLogoutTap;

  const AppDrawer({
    super.key,
    required this.userName,
    this.userEmail,
    this.avatarUrl,
    required this.items,
    this.onProfileTap,
    this.onLogoutTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            AppListTile(
              title: userName,
              subtitle: userEmail,
              leading: AppCircularAvatar(
                name: userName,
                networkImageUrl: avatarUrl,
              ),
              onTap: onProfileTap,
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  for (final item in items)
                    AppListTile(
                      title: item.title,
                      leading: AppIcon(icon: item.icon, color: colors.primary),
                      trailing: CounterBadge(count: item.badgeCount),
                      selected: item.selected,
                      onTap: item.onTap,
                    ),
                ],
              ),
            ),
            if (onLogoutTap != null) ...[
              const Divider(height: 1),
              AppListTile(
                title: context.tr('logout'),
                leading: AppIcon(icon: AppIcons.logout, color: colors.error),
                onTap: onLogoutTap,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class AppDrawerItem {
  final String title;
  final IconData icon;
  final int badgeCount;
  final bool selected;
  final VoidCallback? onTap;

  const AppDrawerItem({
    required this.title,
    required this.icon,
    this.badgeCount = 0,
    this.selected = false,
    this.onTap,
  });
}
