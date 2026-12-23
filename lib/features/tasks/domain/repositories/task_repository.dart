import 'package:flutter_starter_kit/features/tasks/domain/entities/task.dart';

abstract class TaskRepository {
  Future<List<Task>> fetchTasks();

  /// Adds the task, or replaces the one with the same id.
  Future<void> saveTask(Task task);
  Future<void> deleteTask(String id);
}
