import 'package:flutter_riverpod/flutter_riverpod.dart';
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
    AsyncNotifierProvider<NotificationsNotifier, List<AppNotification>>(
      NotificationsNotifier.new,
    );

final hasUnreadNotificationsProvider = Provider<bool>(
  (ref) =>
      ref.watch(notificationsProvider).value?.any((n) => !n.isRead) ?? false,
);

class NotificationsNotifier extends AsyncNotifier<List<AppNotification>> {
  @override
  Future<List<AppNotification>> build() =>
      ref.watch(notificationRepositoryProvider).fetchNotifications();

  Future<void> markAsRead(String id) => _markAsRead({id});

  Future<void> markAllAsRead() =>
      _markAsRead({for (final n in state.value ?? <AppNotification>[]) n.id});

  Future<void> _markAsRead(Set<String> ids) async {
    await ref.read(notificationRepositoryProvider).markAsRead(ids);
    state = AsyncData([
      for (final n in state.value ?? <AppNotification>[])
        if (ids.contains(n.id)) n.copyWith(isRead: true) else n,
    ]);
  }
}
