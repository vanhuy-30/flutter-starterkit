import 'package:equatable/equatable.dart';

enum TaskCategory { work, personal, health, study }

class Task extends Equatable {
  final String id;
  final String title;
  final String note;
  final TaskCategory category;
  final DateTime dueAt;
  final bool isDone;

  const Task({
    required this.id,
    required this.title,
    this.note = '',
    required this.category,
    required this.dueAt,
    this.isDone = false,
  });

  Task copyWith({bool? isDone}) => Task(
    id: id,
    title: title,
    note: note,
    category: category,
    dueAt: dueAt,
    isDone: isDone ?? this.isDone,
  );

  @override
  List<Object?> get props => [id, title, note, category, dueAt, isDone];
}
