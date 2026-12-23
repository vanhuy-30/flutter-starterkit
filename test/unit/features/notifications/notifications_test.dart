import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/core/error/exceptions.dart';
import 'package:flutter_starter_kit/core/models/paged_list.dart';
import 'package:flutter_starter_kit/features/notifications/domain/entities/app_notification.dart';
import 'package:flutter_starter_kit/features/notifications/domain/repositories/notification_repository.dart';
import 'package:flutter_starter_kit/features/notifications/presentation/state/notifications_notifier.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/pump_app.dart';

/// Three pages of 20.
class _Repository implements NotificationRepository {
  final requested = <String?>[];
  bool isOffline = false;

  @override
  Future<PagedList<AppNotification>> fetchNotifications({
    String? cursor,
  }) async {
    requested.add(cursor);
    if (isOffline) throw const NoInternetException();
    final start = int.parse(cursor ?? '0');
    return PagedList([
      for (var i = start; i < start + 20; i++)
        AppNotification(
          id: '$i',
          title: 'Title $i',
          body: 'Body',
          sentAt: DateTime.now(),
        ),
    ], nextCursor: start < 40 ? '${start + 20}' : null);
  }

  @override
  Future<void> markAsRead(String id) async {
    if (isOffline) throw const NoInternetException();
  }

  @override
  Future<void> markAllAsRead() async {}
}

void main() {
  late _Repository repository;

  setUp(() => repository = _Repository());

  Future<void> open(WidgetTester tester) async {
    final router = await pumpApp(
      tester,
      overrides: [notificationRepositoryProvider.overrideWithValue(repository)],
    );
    router.go(Routes.notifications);
    await settle(tester);
  }

  Future<void> scrollDown(WidgetTester tester) async {
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -3000));
    await settle(tester);
  }

  testWidgets('loads the next page only when the user gets near it', (
    tester,
  ) async {
    await open(tester);
    expect(repository.requested, [null]);
    expect(find.text('Title 0'), findsOneWidget);
    // Rows below the screen are not built.
    expect(find.text('Title 19', skipOffstage: false), findsNothing);

    for (var i = 0; i < 4; i++) {
      await scrollDown(tester);
    }
    expect(repository.requested, [null, '20', '40']);
    expect(find.text('Title 59'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('keeps the list and can retry when a page fails', (tester) async {
    await open(tester);
    repository.isOffline = true;
    await scrollDown(tester);
    await scrollDown(tester);
    expect(repository.requested, [null, '20']);
    expect(find.text('Title 19'), findsOneWidget);
    expect(find.text('Please check your internet connection'), findsOneWidget);

    repository.isOffline = false;
    await tester.tap(find.text('Try again'));
    await settle(tester);
    await scrollDown(tester);
    expect(find.text('Please check your internet connection'), findsNothing);
    expect(repository.requested.take(3), [null, '20', '20']);
  });

  testWidgets('a notification stays unread when that cannot be saved', (
    tester,
  ) async {
    await open(tester);
    final unread = find.bySemanticsLabel(RegExp('^Unread'));
    final count = unread.evaluate().length;
    repository.isOffline = true;
    await tester.tap(find.text('Title 0'));
    await settle(tester);

    expect(unread.evaluate().length, count);
    expect(find.text('Please check your internet connection'), findsOneWidget);
  });
}
