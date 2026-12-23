import 'package:flutter_starter_kit/shared/design_system/atoms/app_text.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

/// Card with a title and optional subtitle, description and widgets around it.
class AppInfoCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? description;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final double elevation;
  final EdgeInsetsGeometry margin;

  const AppInfoCard({
    super.key,
    required this.title,
    this.subtitle,
    this.description,
    this.leading,
    this.trailing,
    this.onTap,
    this.backgroundColor,
    this.elevation = 2,
    this.margin = const EdgeInsets.symmetric(vertical: 4),
  });

  @override
  Widget build(BuildContext context) {
    final secondary = context.colors.onSurfaceVariant;

    return Card(
      margin: margin,
      color: backgroundColor,
      elevation: elevation,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(borderRadius: AppSizes.radiusMd),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: AppSizes.paddingMd,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (leading != null) ...[leading!, const SizedBox(width: 12)],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(title, fontWeight: FontWeight.w600),
                        if (subtitle != null) ...[
                          const SizedBox(height: 4),
                          AppText(subtitle!, color: secondary),
                        ],
                      ],
                    ),
                  ),
                  ?trailing,
                ],
              ),
              if (description != null) ...[
                const SizedBox(height: 8),
                AppText(description!, color: secondary, maxLines: 3),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
