import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab3/models/todo.dart';
import 'package:lab3/screens/todo_form_screen.dart';
import 'package:lab3/state/todo_cubit.dart';
import 'package:lab3/state/todo_state.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ToDoS')),

      body: BlocBuilder<TodoCubit, TodoState>(
        builder: (context, state) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Поиск по названию',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (query) =>
                      context.read<TodoCubit>().setSearch(query),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<StatusFilter>(
                    showSelectedIcon: false,
                    segments: const [
                      ButtonSegment(
                        value: StatusFilter.all,
                        label: Text('Все'),
                      ),
                      ButtonSegment(
                        value: StatusFilter.active,
                        label: Text('Активные'),
                      ),
                      ButtonSegment(
                        value: StatusFilter.completed,
                        label: Text('Выполненные'),
                      ),
                    ],
                    selected: {state.statusFilter},
                    onSelectionChanged: (selection) => context
                        .read<TodoCubit>()
                        .setStatusFilter(selection.first),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              Expanded(child: _TodoList(state: state)),
            ],
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        tooltip: 'Новая задача',
        onPressed: () => openTodoForm(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _TodoList extends StatelessWidget {
  final TodoState state;

  const _TodoList({required this.state});

  @override
  Widget build(BuildContext context) {
    final todos = state.filteredTodos;

    if (state.todos.isEmpty) {
      return const Center(child: Text('Список пуст'));
    }
    if (todos.isEmpty) {
      return const Center(child: Text('Ничего не найдено'));
    }

    return ListView.builder(
      itemCount: todos.length,
      itemBuilder: (context, index) => _TodoTile(todo: todos[index]),
    );
  }
}

class _TodoTile extends StatelessWidget {
  final Todo todo;

  const _TodoTile({required this.todo});

  @override
  Widget build(BuildContext context) {
    // локальная копия, чтобы Dart сузил DateTime? до DateTime
    final deadline = todo.deadline;
    final dateText = deadline != null
        ? 'Срок: ${formatDate(deadline)}'
        : 'Создана: ${formatDate(todo.creationDate)}';

    return ListTile(
      onTap: () => openTodoForm(context, todo: todo),
      leading: Checkbox(
        value: todo.isCompleted,
        onChanged: (_) => context.read<TodoCubit>().toggleCompleted(todo),
      ),
      title: Text(
        todo.title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
          color: todo.isCompleted ? Theme.of(context).disabledColor : null,
        ),
      ),
      subtitle: Text('$dateText · ${todo.priority.label}'),
      trailing: IconButton(
        tooltip: 'Удалить',
        icon: const Icon(Icons.delete_outline),
        onPressed: () => _delete(context),
      ),
    );
  }

  void _delete(BuildContext context) {
    context.read<TodoCubit>().delete(todo.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Удалено: ${todo.title}')));
  }
}

void openTodoForm(BuildContext context, {Todo? todo}) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => TodoFormScreen(todo: todo)),
  );
}

String formatDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  return '$day.$month.${date.year}';
}
