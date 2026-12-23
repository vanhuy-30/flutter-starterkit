import 'dart:async';

import 'package:flutter_starter_kit/core/error/exceptions.dart';
import 'package:flutter_starter_kit/features/home/presentation/pages/home_page.dart';
import 'package:flutter_starter_kit/features/tasks/data/repositories/sample_task_repository.dart';
import 'package:flutter_starter_kit/features/tasks/domain/entities/task.dart';
import 'package:flutter_starter_kit/features/tasks/presentation/state/tasks_notifier.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/pump_app.dart';

const _offline = 'Please check your internet connection';

/// Answers each change with [response].
class _Repository extends SampleTaskRepository {
  Future<void> Function() response = () async =>
      throw const NoInternetException();
  int saves = 0;

  @override
  Future<void> saveTask(Task task) async {
    saves++;
    await response();
    await super.saveTask(task);
  }

  @override
  Future<void> deleteTask(String id) async {
    await response();
    await super.deleteTask(id);
  }
}

void main() {
  late _Repository repository;

  setUp(() => repository = _Repository());

  Future<void> open(WidgetTester tester) => pumpApp(
    tester,
    overrides: [taskRepositoryProvider.overrideWithValue(repository)],
  );

  testWidgets('a check that cannot be saved is taken back', (tester) async {
    await open(tester);
    await tester.tap(find.byTooltip('Mark as done').first);
    await settle(tester);

    expect(find.text('2 of 5 done'), findsOneWidget);
    expect(find.text(_offline), findsOneWidget);
  });

  testWidgets('a task that cannot be deleted comes back', (tester) async {
    await open(tester);
    await tester.tap(find.text('Send the project proposal'));
    await settle(tester);
    await tester.tap(find.byTooltip('Delete task'));
    await settle(tester);
    await tester.tap(find.text('Delete'));
    await settle(tester);

    expect(find.byType(HomePage), findsOneWidget);
    expect(find.text('Send the project proposal'), findsOneWidget);
    expect(find.text(_offline), findsOneWidget);
  });

  testWidgets('the form stays open when the task cannot be saved', (
    tester,
  ) async {
    await open(tester);
    await tester.tap(find.text('New task'));
    await settle(tester);
    await tester.enterText(find.byType(TextFormField).first, 'Water plants');
    await tester.tap(find.text('Add task'));
    await settle(tester);

    expect(find.text(_offline).hitTestable(), findsOneWidget);
    expect(find.text('Water plants'), findsOneWidget);

    repository.response = () async {};
    await tester.tap(find.text('Add task'));
    await settle(tester);
    expect(find.text('Add task'), findsNothing);
    expect(find.text('2 of 6 done'), findsOneWidget);
  });

  testWidgets('tapping twice adds one task', (tester) async {
    final response = Completer<void>();
    repository.response = () => response.future;
    await open(tester);
    await tester.tap(find.text('New task'));
    await settle(tester);
    await tester.enterText(find.byType(TextFormField).first, 'Water plants');

    final button = tester.getCenter(find.text('Add task'));
    await tester.tapAt(button);
    await tester.pump();
    await tester.tapAt(button);
    await tester.pump();
    response.complete();
    await settle(tester);

    expect(repository.saves, 1);
    expect(find.text('Water plants'), findsOneWidget);
  });
}
