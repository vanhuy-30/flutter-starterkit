import 'package:flutter_starter_kit/app/routes/route_paths.dart';
import 'package:flutter_starter_kit/features/home/presentation/pages/home_page.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/pages/task_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('checking a task updates the summary of the day', (tester) async {
    await pumpApp(tester);
    expect(find.text('2 of 5 done'), findsOneWidget);
    expect(find.textContaining('Next: Send the project'), findsOneWidget);

    await tester.tap(find.byTooltip('Mark as done').first);
    await settle(tester);

    expect(find.text('3 of 5 done'), findsOneWidget);
    expect(find.textContaining('Next: Buy groceries'), findsOneWidget);
  });

  testWidgets('adds a task to the selected day', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('New task'));
    await settle(tester);

    await tester.tap(find.text('Add task'));
    await settle(tester);
    expect(find.text('Enter a title'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, 'Water plants');
    await tester.tap(find.text('Add task'));
    await settle(tester);

    expect(find.text('Water plants'), findsOneWidget);
    expect(find.text('2 of 6 done'), findsOneWidget);
  });

  testWidgets('opens a task and deletes it after a confirmation', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.text('Send the project proposal'));
    await settle(tester);
    expect(find.byType(TaskPage), findsOneWidget);
    expect(find.byType(NavigationBar).hitTestable(), findsNothing);

    await tester.tap(find.byTooltip('Delete task'));
    await settle(tester);
    await tester.tap(find.text('Delete'));
    await settle(tester);

    expect(find.byType(TaskPage), findsNothing);
    expect(find.byType(HomePage), findsOneWidget);
    expect(find.text('Send the project proposal'), findsNothing);
    expect(find.text('2 of 4 done'), findsOneWidget);
  });

  testWidgets('edits a task and keeps the change after a refresh', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.text('Send the project proposal'));
    await settle(tester);
    await tester.tap(find.byTooltip('Edit task'));
    await settle(tester);

    final title = find.widgetWithText(
      TextFormField,
      'Send the project proposal',
    );
    await tester.enterText(title, 'Send the final proposal');
    await tester.ensureVisible(find.text('Save changes'));
    await tester.tap(find.text('Save changes'));
    await settle(tester);
    expect(find.text('Send the final proposal'), findsOneWidget);
    expect(find.text('2:00 PM'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await settle(tester);
    await tester.fling(find.text('Today'), const Offset(0, 400), 1000);
    await settle(tester);
    expect(find.text('Send the final proposal'), findsOneWidget);
    expect(find.text('Send the project proposal'), findsNothing);
    expect(find.text('2 of 5 done'), findsOneWidget);
  });

  testWidgets('says so when the task of a link does not exist', (tester) async {
    final router = await pumpApp(tester);
    router.go(Routes.task('unknown'));
    await settle(tester);

    expect(find.text('Task not found'), findsOneWidget);
    // The home page is below it.
    await tester.tap(find.byType(BackButton));
    await settle(tester);
    expect(router.state.uri.path, Routes.home);
  });

  testWidgets('search filters by text and category', (tester) async {
    final router = await pumpApp(tester);
    router.go(Routes.search);
    await settle(tester);

    await tester.enterText(find.byType(EditableText), 'PROPOSAL');
    await settle(tester);
    expect(find.text('Send the project proposal'), findsOneWidget);
    expect(find.text('Morning run'), findsNothing);

    await tester.tap(find.widgetWithText(FilterChip, 'Health'));
    await settle(tester);
    expect(find.text('No tasks found'), findsOneWidget);
  });

  testWidgets('sample tasks follow the language of the app', (tester) async {
    final router = await pumpApp(tester);
    await tester.tap(find.byTooltip('Mark as done').first);
    await settle(tester);

    router.go(Routes.settings);
    await settle(tester);
    await tester.tap(find.text('Language'));
    await settle(tester);
    await tester.tap(find.text('Tiếng Việt'));
    await settle(tester);
    router.go(Routes.home);
    await settle(tester);

    expect(find.text('Gửi đề xuất dự án'), findsOneWidget);
    expect(find.text('Đã xong 3/5'), findsOneWidget);
  });
}
