import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/features/notifications/domain/entities/app_notification.dart';
import 'package:flutter_starter_kit/features/notifications/domain/repositories/notification_repository.dart';

/// Sample notifications, kept in memory until the app closes.
/// Replace it with a repository that calls your API.
class SampleNotificationRepository implements NotificationRepository {
  static const _delay = Duration(milliseconds: 600);

  final _started = DateTime.now();
  final _read = {'sample_3'};

  @override
  Future<List<AppNotification>> fetchNotifications() async {
    await Future<void>.delayed(_delay);
    return [
      AppNotification(
        id: 'sample_1',
        title: 'sample_notification_reminder'.tr(),
        body: 'sample_notification_reminder_body'.tr(),
        sentAt: _started.subtract(const Duration(minutes: 5)),
      ),
      AppNotification(
        id: 'sample_2',
        title: 'sample_notification_summary'.tr(),
        body: 'sample_notification_summary_body'.tr(),
        sentAt: _started.subtract(const Duration(hours: 3)),
      ),
      AppNotification(
        id: 'sample_3',
        title: 'sample_notification_welcome'.tr(),
        body: 'sample_notification_welcome_body'.tr(),
        sentAt: _started.subtract(const Duration(days: 1)),
      ),
    ].map((n) => n.copyWith(isRead: _read.contains(n.id))).toList();
  }

  @override
  Future<void> markAsRead(Iterable<String> ids) async => _read.addAll(ids);
}
