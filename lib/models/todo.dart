enum TaskPriority { low, medium, high }

extension TaskPriorityLabel on TaskPriority {
  String get label => switch (this) {
    TaskPriority.low => 'Низкий',
    TaskPriority.medium => 'Средний',
    TaskPriority.high => 'Высокий',
  };
}

class Todo {
  final int id;
  final String title;
  final bool isCompleted;
  final DateTime creationDate;
  final DateTime? deadline;
  final TaskPriority priority;

  const Todo({
    required this.id,
    required this.title,
    this.isCompleted = false,
    required this.creationDate,
    this.deadline,
    required this.priority,
  });

  Todo copyWith({
    String? title,
    bool? isCompleted,
    DateTime? deadline,
    TaskPriority? priority,
  }) {
    return Todo(
      id: id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      creationDate: creationDate,
      deadline: deadline ?? this.deadline,
      priority: priority ?? this.priority,
    );
  }
}
