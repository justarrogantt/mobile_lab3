import 'package:lab3/models/todo.dart';

class TodoRepository {
  final List<Todo> _todos = [];
  int _nextId = 1;

  List<Todo> getAll() => List.unmodifiable(_todos);

  Todo add({
    required String title,
    required TaskPriority priority,
    DateTime? deadline,
  }) {
    final todo = Todo(
      id: _nextId++,
      title: title,
      creationDate: DateTime.now(),
      deadline: deadline,
      priority: priority,
    );
    _todos.add(todo);
    return todo;
  }

  void update(Todo updated) {
    final index = _todos.indexWhere((t) => t.id == updated.id);
    if (index != -1) {
      _todos[index] = updated;
    }
  }

  void delete(int id) {
    _todos.removeWhere((t) => t.id == id);
  }
}
