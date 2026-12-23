import 'package:flutter_starter_kit/core/models/paged_list.dart';
import 'package:flutter_starter_kit/features/notifications/domain/entities/app_notification.dart';

abstract class NotificationRepository {
  /// Newest first. Pass the [PagedList.nextCursor] of a page to get the next
  /// one.
  Future<PagedList<AppNotification>> fetchNotifications({String? cursor});
  Future<void> markAsRead(String id);

  /// Includes the ones that are not loaded yet.
  Future<void> markAllAsRead();
}
