import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/core/models/paged_list.dart';
import 'package:flutter_starter_kit/features/notifications/domain/entities/app_notification.dart';
import 'package:flutter_starter_kit/features/notifications/domain/repositories/notification_repository.dart';

/// Sample notifications, kept in memory until the app closes.
/// Replace it with a repository that calls your API.
class SampleNotificationRepository implements NotificationRepository {
  static const _delay = Duration(milliseconds: 600);
  static const _pageSize = 20;

  /// Days with a summary, enough to fill a few pages.
  static const _days = 45;

  final _started = DateTime.now();
  final _unread = {'sample_reminder', 'sample_start'};

  @override
  Future<PagedList<AppNotification>> fetchNotifications({
    String? cursor,
  }) async {
    await Future<void>.delayed(_delay);
    final all = _samples();
    final start = int.parse(cursor ?? '0');
    final end = min(start + _pageSize, all.length);
    return PagedList(
      all.sublist(start, end),
      nextCursor: end < all.length ? '$end' : null,
    );
  }

  @override
  Future<void> markAsRead(String id) async => _unread.remove(id);

  @override
  Future<void> markAllAsRead() async => _unread.clear();

  List<AppNotification> _samples() {
    AppNotification sample(
      String id,
      String title,
      String body,
      Duration age,
    ) => AppNotification(
      id: id,
      title: title,
      body: body,
      sentAt: _started.subtract(age),
      isRead: !_unread.contains(id),
    );

    return [
      sample(
        'sample_reminder',
        'sample_notification_reminder'.tr(),
        'sample_notification_reminder_body'.tr(),
        const Duration(minutes: 5),
      ),
      sample(
        'sample_start',
        'sample_notification_start'.tr(),
        'sample_notification_start_body'.tr(),
        const Duration(hours: 3),
      ),
      for (var day = 1; day <= _days; day++)
        sample(
          'sample_day_$day',
          'sample_notification_day'.tr(),
          'sample_notification_day_body'.tr(args: ['${2 + day * 3 % 5}']),
          Duration(days: day),
        ),
      sample(
        'sample_welcome',
        'sample_notification_welcome'.tr(),
        'sample_notification_welcome_body'.tr(),
        const Duration(days: _days + 1),
      ),
    ];
  }
}
