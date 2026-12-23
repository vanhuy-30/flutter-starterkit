import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_starter_kit/features/auth/presentation/state/auth_providers.dart';
import 'package:flutter_starter_kit/features/tasks/data/repositories/sample_task_repository.dart';
import 'package:flutter_starter_kit/features/tasks/domain/entities/task.dart';
import 'package:flutter_starter_kit/features/tasks/domain/repositories/task_repository.dart';

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  // Starts again for another user.
  ref.watch(currentUserProvider.select((user) => user?.id));
  return SampleTaskRepository();
});

final tasksProvider = AsyncNotifierProvider<TasksNotifier, List<Task>>(
  TasksNotifier.new,
);

/// All tasks, earliest first.
class TasksNotifier extends AsyncNotifier<List<Task>> {
  TaskRepository get _repository => ref.read(taskRepositoryProvider);

  @override
  Future<List<Task>> build() async =>
      _sorted(await ref.watch(taskRepositoryProvider).fetchTasks());

  /// Changes the list once the task is saved. Throws when that fails.
  Future<void> save(Task task) async {
    await _repository.saveTask(task);
    _replace(task.id, task);
  }

  /// Changes the list at once. Takes it back and throws when saving fails.
  Future<void> toggle(Task task) async {
    final toggled = task.copyWith(isDone: !task.isDone);
    _replace(task.id, toggled);
    try {
      await _repository.saveTask(toggled);
    } catch (_) {
      _replace(task.id, task);
      rethrow;
    }
  }

  /// Changes the list at once. Takes it back and throws when deleting fails.
  Future<void> delete(Task task) async {
    _replace(task.id, null);
    try {
      await _repository.deleteTask(task.id);
    } catch (_) {
      _replace(task.id, task);
      rethrow;
    }
  }

  /// Puts [task] in the place of the task with this [id], or removes it.
  void _replace(String id, Task? task) {
    // The user may have signed out while the request was running.
    if (!ref.mounted) return;
    state = AsyncData(
      _sorted([
        for (final other in state.value ?? <Task>[])
          if (other.id != id) other,
        ?task,
      ]),
    );
  }

  static List<Task> _sorted(List<Task> tasks) =>
      tasks..sort((a, b) => a.dueAt.compareTo(b.dueAt));
}
