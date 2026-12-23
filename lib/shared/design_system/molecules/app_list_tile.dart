import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_motion.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

/// Row of a list, menu or drawer.
class AppListTile extends StatelessWidget {
  final String title;
  final String? subtitle;

  /// Shown on a soft square. Use [leading] for anything else.
  final IconData? icon;
  final Widget? leading;

  /// Current value, shown at the end of the row.
  final String? value;
  final Widget? trailing;

  /// Shows an arrow, for rows that open another page.
  final bool showArrow;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool selected;
  final bool enabled;
  final bool isDestructive;

  const AppListTile({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.leading,
    this.value,
    this.trailing,
    this.showArrow = false,
    this.onTap,
    this.onLongPress,
    this.selected = false,
    this.enabled = true,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final titleColor = !enabled
        ? colors.onSurfaceVariant
        : isDestructive
        ? colors.error
        : selected
        ? colors.onPrimaryContainer
        : colors.onSurface;

    return Material(
      color: selected ? colors.primaryContainer : Colors.transparent,
      child: InkWell(
        onTap: enabled ? onTap : null,
        onLongPress: enabled ? onLongPress : null,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 60),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.md,
              vertical: 10,
            ),
            child: Row(
              children: [
                if (leading != null) ...[leading!, const SizedBox(width: 14)],
                if (icon != null) ...[
                  AppIconBox(icon: icon!, isDestructive: isDestructive),
                  const SizedBox(width: 14),
                ],
                Expanded(
                  // The value moves below a title that needs the space.
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: context.text.bodyLarge
                                .weight(FontWeight.w500)
                                .tint(titleColor),
                          ),
                          if (subtitle != null)
                            Text(
                              subtitle!,
                              style: selected
                                  ? context.text.bodySmall.tint(titleColor)
                                  : context.text.bodySmall,
                            ),
                        ],
                      ),
                      if (value != null)
                        Text(
                          value!,
                          style: context.text.bodyMedium.tint(
                            colors.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                ),
                if (trailing != null) ...[const SizedBox(width: 12), trailing!],
                if (showArrow) ...[
                  const SizedBox(width: 6),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: AppSizes.iconMd,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Icon on a soft square in the color of the brand.
class AppIconBox extends StatelessWidget {
  final IconData icon;
  final double size;
  final bool isDestructive;

  /// Gray, for something that is finished or already read.
  final bool isMuted;

  const AppIconBox({
    super.key,
    required this.icon,
    this.size = 40,
    this.isDestructive = false,
    this.isMuted = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final (background, foreground) = isDestructive
        ? (colors.errorContainer, colors.onErrorContainer)
        : isMuted
        ? (colors.surfaceContainerHighest, colors.onSurfaceVariant)
        : (colors.primaryContainer, colors.onPrimaryContainer);

    return AnimatedContainer(
      duration: AppMotion.of(context, AppMotion.fast),
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Icon(icon, size: size * 0.5, color: foreground),
    );
  }
}
