import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_icon.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_text.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:material_ui/material_ui.dart';

/// Shown instead of a list or page that has nothing to display.
class AppEmptyState extends StatelessWidget {
  final String message;
  final String? description;
  final IconData? icon;
  final VoidCallback? onAction;
  final String? actionText;

  const AppEmptyState({
    super.key,
    required this.message,
    this.description,
    this.icon,
    this.onAction,
    this.actionText,
  });

  @override
  Widget build(BuildContext context) {
    final secondary = context.colors.onSurfaceVariant;

    return Center(
      child: Padding(
        padding: AppSizes.paddingXl,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              AppIcon(icon: icon, size: 64, color: secondary),
              const SizedBox(height: 24),
            ],
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            if (description != null) ...[
              const SizedBox(height: 8),
              Text(
                description!,
                textAlign: TextAlign.center,
                style: TextStyle(color: secondary),
              ),
            ],
            if (onAction != null && actionText != null) ...[
              const SizedBox(height: 24),
              ElevatedButton(onPressed: onAction, child: Text(actionText!)),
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
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                AppText(subtitle!, color: context.colors.onSurfaceVariant),
              ],
            ],
          ),
        ),
        if (onSeeAllPressed != null)
          TextButton(
            onPressed: onSeeAllPressed,
            child: Text(context.tr('see_all')),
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
      spacing: size,
      children: [
        for (var page = 0; page < totalPages; page++)
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: page == currentPage
                  ? context.colors.primary
                  : context.colors.outline,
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
    final error = context.colors.error;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: error.withValues(alpha: 0.08),
        borderRadius: AppSizes.radiusSm,
        border: Border.all(color: error.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            children: [
              AppIcon(icon: AppIcons.errorOutlined, color: error, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(message, style: TextStyle(color: error)),
              ),
            ],
          ),
          if (onRetry != null)
            TextButton(
              onPressed: onRetry,
              child: Text(context.tr('try_again')),
            ),
        ],
      ),
    );
  }
}
