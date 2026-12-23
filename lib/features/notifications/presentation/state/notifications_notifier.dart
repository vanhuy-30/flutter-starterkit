import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/core/models/paged_list.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';
import 'package:flutter_starter_kit/features/notifications/data/repositories/sample_notification_repository.dart';
import 'package:flutter_starter_kit/features/notifications/domain/entities/app_notification.dart';
import 'package:flutter_starter_kit/features/notifications/domain/repositories/notification_repository.dart';

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  // Starts again for another user.
  ref.watch(currentUserProvider.select((user) => user?.id));
  return SampleNotificationRepository();
});

final notificationsProvider =
    AsyncNotifierProvider<NotificationsNotifier, PagedList<AppNotification>>(
      NotificationsNotifier.new,
    );

final hasUnreadNotificationsProvider = Provider<bool>(
  (ref) =>
      ref.watch(notificationsProvider).value?.items.any((n) => !n.isRead) ??
      false,
);

/// Example of a list that loads page by page.
class NotificationsNotifier extends AsyncNotifier<PagedList<AppNotification>> {
  NotificationRepository get _repository =>
      ref.read(notificationRepositoryProvider);

  @override
  Future<PagedList<AppNotification>> build() =>
      ref.watch(notificationRepositoryProvider).fetchNotifications();

  /// Adds the next page. The list keeps the error if that fails.
  Future<void> loadMore() async {
    final list = state.value;
    if (list == null || !list.hasMore || list.isLoadingMore) return;

    state = AsyncData(list.loadingMore());
    PagedList<AppNotification>? page;
    Object? error;
    try {
      page = await _repository.fetchNotifications(cursor: list.nextCursor);
    } catch (e) {
      error = e;
    }

    if (!ref.mounted) return;
    final current = state.value;
    // The list may have been refreshed in the meantime.
    if (current == null || current.nextCursor != list.nextCursor) return;
    state = AsyncData(
      page != null ? current.followedBy(page) : current.loadMoreFailed(error!),
    );
  }

  /// Changes the list at once. Takes it back and throws when saving fails.
  Future<void> markAsRead(String id) =>
      _markAsRead({id}, () => _repository.markAsRead(id));

  /// Changes the list at once. Takes it back and throws when saving fails.
  Future<void> markAllAsRead() => _markAsRead({
    for (final n in state.value?.items ?? <AppNotification>[])
      if (!n.isRead) n.id,
  }, _repository.markAllAsRead);

  Future<void> _markAsRead(
    Set<String> ids,
    Future<void> Function() save,
  ) async {
    _setRead(ids, isRead: true);
    try {
      await save();
    } catch (_) {
      _setRead(ids, isRead: false);
      rethrow;
    }
  }

  void _setRead(Set<String> ids, {required bool isRead}) {
    if (!ref.mounted) return;
    final list = state.value;
    if (list == null) return;
    state = AsyncData(
      list.map((n) => ids.contains(n.id) ? n.copyWith(isRead: isRead) : n),
    );
  }
}
