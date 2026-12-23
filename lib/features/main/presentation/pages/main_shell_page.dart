import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter_starter_kit/core/utils/extensions.dart';
import 'package:flutter_starter_kit/shared/design_system/art/block_art.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Tabs of the app. Each tab keeps its own pages when the user switches.
///
/// They are at the bottom on a phone, and at the side on a tablet or a phone
/// held sideways.
class MainShellPage extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShellPage({super.key, required this.navigationShell});

  static const _tabs = [
    (label: 'home', icon: Icons.home_outlined, openIcon: Icons.home_rounded),
    (
      label: 'search',
      icon: Icons.search_rounded,
      openIcon: Icons.search_rounded,
    ),
    (
      label: 'profile',
      icon: Icons.person_outline_rounded,
      openIcon: Icons.person_rounded,
    ),
  ];

  void _open(int index) => navigationShell.goBranch(
    index,
    // Tapping the open tab returns to its first page.
    initialLocation: index == navigationShell.currentIndex,
  );

  @override
  Widget build(BuildContext context) {
    if (context.isMobile) {
      return Scaffold(
        body: navigationShell,
        bottomNavigationBar: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: _open,
          destinations: [
            for (final tab in _tabs)
              NavigationDestination(
                icon: Icon(tab.icon),
                selectedIcon: Icon(tab.openIcon),
                label: context.tr(tab.label),
              ),
          ],
        ),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            scrollable: true,
            labelType: NavigationRailLabelType.all,
            leading: const Padding(
              padding: EdgeInsets.symmetric(vertical: AppSizes.md),
              child: AppLogo(size: 36),
            ),
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: _open,
            destinations: [
              for (final tab in _tabs)
                NavigationRailDestination(
                  icon: Icon(tab.icon),
                  selectedIcon: Icon(tab.openIcon),
                  label: Text(context.tr(tab.label)),
                  padding: const EdgeInsets.symmetric(vertical: AppSizes.xs),
                ),
            ],
          ),
          Expanded(
            // The rail already keeps clear of the notch on its side.
            child: MediaQuery.removePadding(
              context: context,
              removeLeft: Directionality.of(context) == TextDirection.ltr,
              removeRight: Directionality.of(context) == TextDirection.rtl,
              child: navigationShell,
            ),
          ),
        ],
      ),
    );
  }
}
