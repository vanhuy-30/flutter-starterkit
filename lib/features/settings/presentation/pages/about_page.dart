import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/core/configs/constants.dart';
import 'package:flutter_starter_kit/shared/design_system/art/block_art.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_card.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_list_tile.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_page_body.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('about'))),
      body: AppPageBody(
        children: [
          const SizedBox(height: AppSizes.lg),
          const Center(child: AppLogo(size: 88)),
          const SizedBox(height: AppSizes.lg),
          Text(
            context.tr('app_name'),
            textAlign: TextAlign.center,
            style: context.text.headlineSmall,
          ),
          const SizedBox(height: AppSizes.sm),
          Text(
            context.tr('about_description'),
            textAlign: TextAlign.center,
            style: context.text.bodyMedium.tint(
              context.colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSizes.xl),
          AppCard.list(
            children: [
              AppListTile(
                icon: Icons.tag_rounded,
                title: context.tr('version'),
                value: AppConstants.appVersion,
              ),
              AppListTile(
                icon: Icons.favorite_outline_rounded,
                title: context.tr('licenses'),
                showArrow: true,
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: context.tr('app_name'),
                  applicationVersion: AppConstants.appVersion,
                  applicationIcon: const Padding(
                    padding: EdgeInsets.all(AppSizes.md),
                    child: AppLogo(),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
