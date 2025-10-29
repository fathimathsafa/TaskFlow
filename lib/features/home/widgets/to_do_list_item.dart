import 'package:flutter/material.dart';
import 'package:todolist/core/constants/app_colors.dart';
import 'package:todolist/core/utils/responsive.dart';
import 'package:todolist/features/home/model/todo_model.dart';
import 'package:todolist/features/todays_task/pages/todo_details_page.dart';

class TodoListItem extends StatelessWidget {
  final TodoModel todo;
  const TodoListItem({required this.todo});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => TodoDetailsPage(todo: todo),
          ),
        );
      },
      child: Container(
        padding: Responsive.getPadding(context, all: 16),
        decoration: BoxDecoration(
          color: AppColors.backgroundWhite,
          borderRadius: BorderRadius.circular(Responsive.getBorderRadius(context, 12)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: Responsive.getElevation(context, 8),
              offset: Offset(0, Responsive.getSpacing(context, 2)),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: Responsive.getWidth(context, 12),
              height: Responsive.getWidth(context, 12),
              decoration: BoxDecoration(
                color: (todo.isCompleted ? AppColors.successGreen : AppColors.primaryPurpleLight).withOpacity(0.2),
                borderRadius: BorderRadius.circular(Responsive.getBorderRadius(context, 8)),
              ),
              child: Icon(
                todo.isCompleted ? Icons.check : Icons.assignment,
                size: Responsive.getIconSize(context, 20),
                color: todo.isCompleted ? AppColors.successGreen : AppColors.primaryPurple,
              ),
            ),
            SizedBox(width: Responsive.getSpacing(context, 12)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    todo.title,
                    style: TextStyle(
                      fontSize: Responsive.getFontSize(context, 16),
                      color: AppColors.textDark,
                      fontWeight: FontWeight.w500,
                      decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  if (todo.description != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      todo.description!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: Responsive.getFontSize(context, 14), color: AppColors.textMedium),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}