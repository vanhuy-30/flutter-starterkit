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

  Future<void> save(Task task) async {
    await _repository.saveTask(task);
    _update((tasks) => [...tasks.where((t) => t.id != task.id), task]);
  }

  Future<void> toggle(Task task) => save(task.copyWith(isDone: !task.isDone));

  Future<void> delete(Task task) async {
    await _repository.deleteTask(task.id);
    _update((tasks) => [...tasks.where((t) => t.id != task.id)]);
  }

  void _update(List<Task> Function(List<Task> tasks) change) =>
      state = AsyncData(_sorted(change(state.value ?? [])));

  static List<Task> _sorted(List<Task> tasks) =>
      tasks..sort((a, b) => a.dueAt.compareTo(b.dueAt));
}
