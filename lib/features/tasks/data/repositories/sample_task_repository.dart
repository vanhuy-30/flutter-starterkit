import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_starter_kit/features/tasks/domain/entities/task.dart';
import 'package:flutter_starter_kit/features/tasks/domain/repositories/task_repository.dart';

/// Sample tasks around today, kept in memory until the app closes.
/// Replace it with a repository that calls your API.
class SampleTaskRepository implements TaskRepository {
  static const _delay = Duration(milliseconds: 600);

  /// Whether a sample is done. Its text stays in the language of the app.
  final _checked = <String, bool>{};

  /// New tasks, and samples that the user edited.
  final _saved = <String, Task>{};
  final _deleted = <String>{};

  @override
  Future<List<Task>> fetchTasks() async {
    await Future<void>.delayed(_delay);
    final tasks = {
      for (final task in _samples())
        task.id: task.copyWith(isDone: _checked[task.id]),
      ..._saved,
    }..removeWhere((id, _) => _deleted.contains(id));
    return tasks.values.toList();
  }

  @override
  Future<void> saveTask(Task task) async {
    _deleted.remove(task.id);
    final isSample = _samples().any(
      (sample) => sample.copyWith(isDone: task.isDone) == task,
    );
    if (isSample) {
      _checked[task.id] = task.isDone;
      _saved.remove(task.id);
    } else {
      _saved[task.id] = task;
    }
  }

  @override
  Future<void> deleteTask(String id) async => _deleted.add(id);

  List<Task> _samples() {
    final now = DateTime.now();
    DateTime at(int day, int hour, [int minute = 0]) =>
        DateTime(now.year, now.month, now.day + day, hour, minute);

    return [
      Task(
        id: 'sample_1',
        title: 'sample_task_run'.tr(),
        note: 'sample_task_run_note'.tr(),
        category: TaskCategory.health,
        dueAt: at(0, 6, 30),
        isDone: true,
      ),
      Task(
        id: 'sample_2',
        title: 'sample_task_inbox'.tr(),
        category: TaskCategory.work,
        dueAt: at(0, 9),
        isDone: true,
      ),
      Task(
        id: 'sample_3',
        title: 'sample_task_proposal'.tr(),
        note: 'sample_task_proposal_note'.tr(),
        category: TaskCategory.work,
        dueAt: at(0, 14),
      ),
      Task(
        id: 'sample_4',
        title: 'sample_task_groceries'.tr(),
        note: 'sample_task_groceries_note'.tr(),
        category: TaskCategory.personal,
        dueAt: at(0, 18),
      ),
      Task(
        id: 'sample_5',
        title: 'sample_task_read'.tr(),
        category: TaskCategory.study,
        dueAt: at(0, 21),
      ),
      Task(
        id: 'sample_6',
        title: 'sample_task_dentist'.tr(),
        category: TaskCategory.health,
        dueAt: at(1, 10, 30),
      ),
      Task(
        id: 'sample_7',
        title: 'sample_task_lesson'.tr(),
        category: TaskCategory.study,
        dueAt: at(1, 19),
      ),
      Task(
        id: 'sample_8',
        title: 'sample_task_family'.tr(),
        category: TaskCategory.personal,
        dueAt: at(2, 20),
      ),
      Task(
        id: 'sample_9',
        title: 'sample_task_report'.tr(),
        category: TaskCategory.work,
        dueAt: at(-1, 16),
        isDone: true,
      ),
    ];
  }
}
