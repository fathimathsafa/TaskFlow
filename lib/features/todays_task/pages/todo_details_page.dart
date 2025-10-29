import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist/core/utils/responsive.dart';
import 'package:todolist/core/constants/blur_circle.dart';
import '../../../core/constants/app_colors.dart';
import '../../home/model/todo_model.dart';
import '../../home/providers/todo_provider.dart';

class TodoDetailsPage extends StatelessWidget {
  final TodoModel todo;

  const TodoDetailsPage({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: Stack(
        children: [
          // Background matching the mock: subtle gradient and glows
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFFFFFFF),
                    Color(0xFFF8F6FF),
                    Color(0xFFFFFFFF),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: -80,
            top: Responsive.isMobile(context) ? 40 : 20,
            child: BlurCircle(
              diameter: Responsive.isMobile(context) ? 240 : 280,
              color: AppColors.dotBlue.withOpacity(0.5),
            ),
          ),
          Positioned(
            right: -60,
            bottom: Responsive.isMobile(context) ? 160 : 200,
            child: BlurCircle(
              diameter: Responsive.isMobile(context) ? 220 : 260,
              color: AppColors.dotYellow.withOpacity(0.45),
            ),
          ),
          Positioned(
            left: -40,
            bottom: 80,
            child: BlurCircle(
              diameter: 180,
              color: AppColors.dotPink.withOpacity(0.35),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: Responsive.getPadding(
                context,
                horizontal: Responsive.isMobile(context) ? 20 : 40,
                vertical: Responsive.isMobile(context) ? 20 : 30,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with back and title
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          size: Responsive.getIconSize(context, 16),
                          color: AppColors.textDark,
                        ),
                      ),
                      SizedBox(width: Responsive.getSpacing(context, 20)),
                      Expanded(
                        child: Text(
                          'Todo Details',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: Responsive.getFontSize(context, 20),
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                      ),
                      SizedBox(width: Responsive.getWidth(context, 10)),
                    ],
                  ),

                  SizedBox(height: Responsive.getSpacing(context, 20)),

                  // Content Card
                  Container(
                    width: double.infinity,
                    padding: Responsive.getPadding(context, all: 20),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundWhite,
                      borderRadius: BorderRadius.circular(
                        Responsive.getBorderRadius(context, 12),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: Responsive.getElevation(context, 8),
                          offset: Offset(0, Responsive.getSpacing(context, 2)),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                todo.title,
                                style: TextStyle(
                                  fontSize: Responsive.getFontSize(context, 20),
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textDark,
                                  decoration: todo.isCompleted
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                            ),
                            Container(
                              width: Responsive.getWidth(context, 10),
                              height: Responsive.getWidth(context, 10),
                              decoration: BoxDecoration(
                                color: AppColors.taskCardPink,
                                borderRadius: BorderRadius.circular(
                                  Responsive.getBorderRadius(context, 6),
                                ),
                              ),
                              child: Icon(
                                Icons.business_center_outlined,
                                size: Responsive.getIconSize(context, 16),
                                color: AppColors.taskCardIconPink,
                              ),
                            ),
                          ],
                        ),

                        if (todo.description != null) ...[
                          SizedBox(height: Responsive.getSpacing(context, 12)),
                          Text(
                            todo.description!,
                            style: TextStyle(
                              fontSize: Responsive.getFontSize(context, 14),
                              color: AppColors.textMedium,
                              height: 1.4,
                            ),
                          ),
                        ],

                        SizedBox(height: Responsive.getSpacing(context, 16)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.access_time,
                                  size: Responsive.getIconSize(context, 16),
                                  color: AppColors.primaryPurpleLight,
                                ),
                                SizedBox(width: Responsive.getSpacing(context, 6)),
                                Text(
                                  _formatTime(todo.createdAt),
                                  style: TextStyle(
                                    fontSize: Responsive.getFontSize(context, 12),
                                    color: AppColors.primaryPurpleLight,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            GestureDetector(
                              onTap: () async {
                                await context.read<TodoProvider>().toggleTodo(todo.id);
                                if (context.mounted) Navigator.of(context).pop();
                              },
                              child: Container(
                                padding: Responsive.getPadding(
                                  context,
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.backgroundWhite,
                                  borderRadius: BorderRadius.circular(
                                    Responsive.getBorderRadius(context, 12),
                                  ),
                                  border: Border.all(
                                    color: AppColors.primaryPurpleLight,
                                    width: 1.2,
                                  ),
                                ),
                                child: Text(
                                  todo.isCompleted ? 'Done' : 'Mark Done',
                                  style: TextStyle(
                                    fontSize: Responsive.getFontSize(context, 12),
                                    color: AppColors.primaryPurpleLight,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


String _formatTime(DateTime date) {
  final h = date.hour % 12 == 0 ? 12 : date.hour % 12;
  final m = date.minute.toString().padLeft(2, '0');
  final period = date.hour >= 12 ? 'PM' : 'AM';
  return '$h:$m $period';
}

