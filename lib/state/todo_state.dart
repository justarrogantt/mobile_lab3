import 'package:lab3/models/todo.dart';

enum StatusFilter { all, active, completed }

enum PriorityFilter { low, medium, high, none }

class TodoState {
  final List<Todo> todos;
  final StatusFilter statusFilter;
  final PriorityFilter priorityFilter;
  final String searchField;

  const TodoState({
    this.todos = const [],
    this.statusFilter = StatusFilter.all,
    this.priorityFilter = PriorityFilter.none,
    this.searchField = "",
  });

  List<Todo> get filteredTodos {
    final query = searchField.trim().toLowerCase();

    return todos.where((todo) {
      final matchesStatus = switch (statusFilter) {
        StatusFilter.all => true,
        StatusFilter.active => !todo.isCompleted,
        StatusFilter.completed => todo.isCompleted,
      };

      // имена значений совпадают: PriorityFilter.low <-> TaskPriority.low
      final matchesPriority =
          priorityFilter == PriorityFilter.none ||
          priorityFilter.name == todo.priority.name;

      final matchesSearch = todo.title.toLowerCase().contains(query);

      return matchesStatus && matchesPriority && matchesSearch;
    }).toList();
  }

  TodoState copyWith({
    List<Todo>? todos,
    StatusFilter? statusFilter,
    PriorityFilter? priorityFilter,
    String? searchField,
  }) {
    return TodoState(
      todos: todos ?? this.todos,
      statusFilter: statusFilter ?? this.statusFilter,
      priorityFilter: priorityFilter ?? this.priorityFilter,
      searchField: searchField ?? this.searchField,
    );
  }
}
