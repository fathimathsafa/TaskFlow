import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/responsive.dart';
import '../../home/providers/todo_provider.dart';

class AddProjectButton extends StatelessWidget {
  final TextEditingController projectNameController;
  final TextEditingController descriptionController;

  const AddProjectButton({
    super.key,
    required this.projectNameController,
    required this.descriptionController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: Responsive.getHeight(context, 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.buttonGradientStart,
            AppColors.buttonGradientEnd,
          ],
        ),
        borderRadius: BorderRadius.circular(
          Responsive.getBorderRadius(context, 12),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryPurple.withOpacity(0.3),
            blurRadius: Responsive.getElevation(context, 8),
            offset: Offset(0, Responsive.getSpacing(context, 4)),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () async {
            if (projectNameController.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Please enter a project name'),
                  backgroundColor: Colors.red,
                ),
              );
              return;
            }

            try {
              await context.read<TodoProvider>().addTodo(
                title: projectNameController.text.trim(),
                description: descriptionController.text.trim().isEmpty 
                    ? null 
                    : descriptionController.text.trim(),
              );
              
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Todo added successfully!'),
                    backgroundColor: AppColors.successGreen,
                  ),
                );
                Navigator.of(context).pop();
              }
            } catch (e) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Error: $e'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            }
          },
          borderRadius: BorderRadius.circular(
            Responsive.getBorderRadius(context, 12),
          ),
          child: Center(
            child: Text(
              AppStrings.addProjectButton,
              style: AppTextStyles.buttonLarge.copyWith(
                fontSize: Responsive.getFontSize(context, 16),
                color: AppColors.backgroundWhite,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
