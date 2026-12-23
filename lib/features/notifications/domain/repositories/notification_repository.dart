import 'package:flutter_starter_kit/features/notifications/domain/entities/app_notification.dart';

abstract class NotificationRepository {
  /// Newest first.
  Future<List<AppNotification>> fetchNotifications();
  Future<void> markAsRead(Iterable<String> ids);
}
