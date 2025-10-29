import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/responsive.dart';

class AddTaskHeader extends StatelessWidget {
  const AddTaskHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Responsive.getPadding(
        context,
        horizontal: Responsive.isMobile(context) ? 20 : 40,
        vertical: Responsive.isMobile(context) ? 20 : 30,
      ),
      child: Row(
        children: [
          // Back button
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            
              child: Icon(
                Icons.arrow_back_ios_new,
                size: Responsive.getIconSize(context, 16),
                color: AppColors.textDark,
              ),
            ),
          
          
          SizedBox(width: Responsive.getSpacing(context, 20)),
          
          // Title
          Expanded(
            child: Text(
              AppStrings.addTaskTitle,
              style: AppTextStyles.titleLarge.copyWith(
                fontSize: Responsive.getFontSize(context, 20),
                color: AppColors.textDark,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          // Notification bell
          Stack(
            children: [
              Icon(
                Icons.notifications,
                size: Responsive.getIconSize(context, 24),
                color: AppColors.textDark,
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: Responsive.getWidth(context, 3),
                  height: Responsive.getWidth(context, 3),
                  decoration: BoxDecoration(
                    color: AppColors.notificationBadge,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
