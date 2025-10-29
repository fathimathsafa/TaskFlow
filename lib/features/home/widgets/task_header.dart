import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/responsive.dart';
import '../providers/todo_provider.dart';

class TaskHeader extends StatelessWidget {
  const TaskHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          AppStrings.taskSection,
          style: AppTextStyles.titleLarge.copyWith(
            fontSize: Responsive.getFontSize(context, 20),
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
          ),
        ),
       
        SizedBox(width: Responsive.getSpacing(context, 8)),
        Container(
          padding: Responsive.getPadding(
            context,
            horizontal: 8,
            vertical: 4,
          ),
          decoration: BoxDecoration(
            color: AppColors.primaryPurpleLight,
            borderRadius: BorderRadius.circular(
              Responsive.getBorderRadius(context, 12),
            ),
            border: Border.all(
              color: AppColors.backgroundWhite,
              width: 1,
            ),
          ),
          child: Consumer<TodoProvider>(
            builder: (context, provider, _) {
              final count = provider.todos.length;
              return Text(
                '$count',
                style: AppTextStyles.bodySmall.copyWith(
                  fontSize: Responsive.getFontSize(context, 12),
                  color: AppColors.primaryPurple,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
