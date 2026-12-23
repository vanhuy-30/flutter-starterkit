enum TaskCategory { work, personal, health, study }

class Task {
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
}
