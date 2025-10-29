import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist/core/utils/responsive.dart';
import 'package:todolist/features/home/providers/todo_provider.dart';
import 'package:todolist/features/home/widgets/home_empty.dart';
import 'package:todolist/features/home/widgets/home_error.dart';
import 'package:todolist/features/home/widgets/to_do_list_item.dart';

class TodoListView extends StatelessWidget {
  const TodoListView();

  @override
  Widget build(BuildContext context) {
    return Consumer<TodoProvider>(
      builder: (context, todoProvider, child) {
        if (todoProvider.isLoading && todoProvider.todos.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (todoProvider.error != null) {
          return HomeError(onRetry: todoProvider.loadTodos, message: todoProvider.error!);
        }

        if (todoProvider.todos.isEmpty) {
          return const HomeEmpty();
        }

        return RefreshIndicator(
          onRefresh: () => todoProvider.loadTodos(),
          child: ListView.separated(
            itemCount: todoProvider.todos.length,
            separatorBuilder: (context, _) => SizedBox(
              height: Responsive.getSpacing(context, 16),
            ),
            itemBuilder: (context, index) {
              final todo = todoProvider.todos[index];
              return TodoListItem(todo: todo);
            },
          ),
        );
      },
    );
  }
}