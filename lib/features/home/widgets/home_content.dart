// Foreground content extracted
import 'package:flutter/material.dart';
import 'package:todolist/core/utils/responsive.dart';
import 'package:todolist/features/home/widgets/home_header.dart';
import 'package:todolist/features/home/widgets/task_header.dart';
import 'package:todolist/features/home/widgets/todo_list_view.dart';

class HomeContent extends StatelessWidget {
  const HomeContent();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Responsive.getPadding(
        context,
        horizontal: Responsive.isMobile(context) ? 20 : 40,
        vertical: Responsive.isMobile(context) ? 20 : 30,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HomeHeader(),
          SizedBox(height: Responsive.getSpacing(context, 30)),
          const TaskHeader(),
          SizedBox(height: Responsive.getSpacing(context, 20)),
          const Expanded(child: TodoListView()),
        ],
      ),
    );
  }
}