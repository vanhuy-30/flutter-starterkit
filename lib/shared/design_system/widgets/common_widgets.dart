import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/shared/design_system/art/block_art.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_button.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/buttons/app_text_button.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_motion.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

/// Shown instead of a list or page that has nothing to display.
class AppEmptyState extends StatelessWidget {
  final String message;
  final String? description;

  /// Illustration, see [BlockArts].
  final List<String>? art;
  final VoidCallback? onAction;
  final String? actionText;

  const AppEmptyState({
    super.key,
    required this.message,
    this.description,
    this.art = BlockArts.empty,
    this.onAction,
    this.actionText,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (art != null) ...[
              BlockArt(art!, width: 96),
              const SizedBox(height: AppSizes.lg),
            ],
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.text.titleLarge,
            ),
            if (description != null) ...[
              const SizedBox(height: AppSizes.sm),
              Text(
                description!,
                textAlign: TextAlign.center,
                style: context.text.bodyMedium.tint(
                  context.colors.onSurfaceVariant,
                ),
              ),
            ],
            if (onAction != null && actionText != null) ...[
              const SizedBox(height: AppSizes.lg),
              AppButton(
                text: actionText!,
                onPressed: onAction,
                variant: AppButtonVariant.tonal,
                expanded: false,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Title above a group of content, with an optional "See all" button.
class AppSectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onSeeAllPressed;

  const AppSectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.onSeeAllPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(title, style: context.text.titleLarge),
              ),
              if (subtitle != null)
                Text(subtitle!, style: context.text.bodySmall),
            ],
          ),
        ),
        if (onSeeAllPressed != null)
          AppTextButton(
            label: context.tr('see_all'),
            onPressed: onSeeAllPressed,
          ),
      ],
    );
  }
}

/// Dots that show the current page of a [PageView].
class AppPageIndicator extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final double size;

  const AppPageIndicator({
    super.key,
    required this.currentPage,
    required this.totalPages,
    this.size = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: [
        for (var page = 0; page < totalPages; page++)
          AnimatedContainer(
            duration: AppMotion.of(context, AppMotion.medium),
            curve: AppMotion.curve,
            width: page == currentPage ? size * 3 : size,
            height: size,
            decoration: ShapeDecoration(
              shape: const StadiumBorder(),
              color: page == currentPage
                  ? context.colors.primary
                  : context.colors.outlineVariant,
            ),
          ),
      ],
    );
  }
}

/// Error box with an optional retry button.
class AppErrorMessage extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const AppErrorMessage({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    final color = context.colors.onErrorContainer;

    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: context.colors.errorContainer,
          borderRadius: AppSizes.radiusMd,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              children: [
                Icon(Icons.error_outline_rounded, color: color, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    message,
                    style: context.text.bodyMedium.tint(color),
                  ),
                ),
              ],
            ),
            if (onRetry != null)
              TextButton(
                style: TextButton.styleFrom(foregroundColor: color),
                onPressed: onRetry,
                child: Text(context.tr('try_again')),
              ),
          ],
        ),
      ),
    );
  }
}
