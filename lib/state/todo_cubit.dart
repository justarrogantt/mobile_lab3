import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab3/data/todo_repository.dart';
import 'package:lab3/models/todo.dart';
import 'package:lab3/state/todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  final TodoRepository _repository;

  TodoCubit(this._repository) : super(TodoState(todos: _repository.getAll()));

  void add({
    required String title,
    TaskPriority priority = TaskPriority.medium,
    DateTime? deadline,
  }) {
    _repository.add(
      title: title.trim(),
      priority: priority,
      deadline: deadline,
    );
    _emitTodos();
  }

  void update(Todo updated) {
    _repository.update(updated);
    _emitTodos();
  }

  void delete(int id) {
    _repository.delete(id);
    _emitTodos();
  }

  void toggleCompleted(Todo todo) {
    update(todo.copyWith(isCompleted: !todo.isCompleted));
  }

  // Фильтры и поиск: репозиторий не трогаем, меняем только state

  void setStatusFilter(StatusFilter filter) {
    emit(state.copyWith(statusFilter: filter));
  }

  void setPriorityFilter(PriorityFilter filter) {
    emit(state.copyWith(priorityFilter: filter));
  }

  void setSearch(String query) {
    emit(state.copyWith(searchField: query));
  }

  void _emitTodos() {
    emit(state.copyWith(todos: _repository.getAll()));
  }
}
