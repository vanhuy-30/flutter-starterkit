import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/core/error/error_handler.dart';
import 'package:flutter_starter_kit/core/error/error_snack_bar.dart';
import 'package:flutter_starter_kit/core/models/paged_list.dart';
import 'package:flutter_starter_kit/core/utils/formatters.dart';
import 'package:flutter_starter_kit/features/notifications/domain/entities/app_notification.dart';
import 'package:flutter_starter_kit/features/notifications/presentation/state/notifications_notifier.dart';
import 'package:flutter_starter_kit/shared/design_system/art/block_art.dart';
import 'package:flutter_starter_kit/shared/design_system/atoms/app_loader/skeleton/skeleton_list_item.dart';
import 'package:flutter_starter_kit/shared/design_system/molecules/app_list_tile.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_page_body.dart';
import 'package:flutter_starter_kit/shared/design_system/organisms/app_sliver_list.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_colors.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/app_typography.dart';
import 'package:flutter_starter_kit/shared/design_system/theme/sizes.dart';
import 'package:flutter_starter_kit/shared/design_system/widgets/common_widgets.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsPage extends ConsumerWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifications = ref.watch(notificationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('notifications')),
        actions: [
          if (ref.watch(hasUnreadNotificationsProvider))
            IconButton(
              tooltip: context.tr('mark_all_read'),
              icon: const Icon(Icons.done_all_rounded),
              onPressed: () => showErrorOf(
                context,
                ref.read(notificationsProvider.notifier).markAllAsRead,
              ),
            ),
        ],
      ),
      body: switch (notifications) {
        AsyncValue(value: PagedList(items: [])) => AppEmptyState(
          art: BlockArts.mail,
          message: context.tr('no_notifications'),
          description: context.tr('no_notifications_description'),
        ),
        AsyncValue(:final value?) => RefreshIndicator(
          onRefresh: () => ref.refresh(notificationsProvider.future),
          child: AppSliverPageBody(
            slivers: [
              AppSliverCardList(
                itemCount: value.items.length,
                itemBuilder: (context, index) {
                  final notification = value.items[index];
                  return _NotificationTile(
                    notification: notification,
                    onTap: notification.isRead
                        ? null
                        : () => showErrorOf(
                            context,
                            () => ref
                                .read(notificationsProvider.notifier)
                                .markAsRead(notification.id),
                          ),
                  );
                },
              ),
              if (value.hasMore)
                AppSliverLoadMore(
                  loadedCount: value.items.length,
                  onLoad: ref.read(notificationsProvider.notifier).loadMore,
                  errorMessage: value.loadMoreError == null
                      ? null
                      : ErrorHandler.getMessageFromError(value.loadMoreError),
                ),
            ],
          ),
        ),
        AsyncValue(:final error?) => AppPageBody(
          children: [
            AppErrorMessage(
              message: ErrorHandler.getMessageFromError(error),
              onRetry: () => ref.invalidate(notificationsProvider),
            ),
          ],
        ),
        _ => const AppPageBody(
          children: [
            SkeletonListItem(),
            SizedBox(height: AppSizes.lg),
            SkeletonListItem(),
            SizedBox(height: AppSizes.lg),
            SkeletonListItem(),
          ],
        ),
      },
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final AppNotification notification;
  final VoidCallback? onTap;

  const _NotificationTile({required this.notification, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isRead = notification.isRead;

    return Semantics(
      label: isRead ? null : context.tr('unread'),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppIconBox(
                icon: isRead
                    ? Icons.notifications_none_rounded
                    : Icons.notifications_active_outlined,
                isMuted: isRead,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(
                      notification.title,
                      style: context.text.bodyLarge.weight(
                        isRead ? FontWeight.w400 : FontWeight.w600,
                      ),
                    ),
                    Text(
                      notification.body,
                      style: context.text.bodyMedium.tint(
                        context.colors.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      Formatters.relativeTime(notification.sentAt),
                      style: context.text.labelSmall.tint(
                        context.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (!isRead)
                Padding(
                  padding: const EdgeInsets.only(left: 8, top: 8),
                  child: CircleAvatar(
                    radius: 4,
                    backgroundColor: context.colors.primary,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
