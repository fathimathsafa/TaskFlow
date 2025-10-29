import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/responsive.dart';

class TodoCard extends StatelessWidget {
  const TodoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: Responsive.getPadding(
        context,
        all: 20,
      ),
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
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Task title and category icon
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  AppStrings.officeProject,
                  style: AppTextStyles.titleLarge.copyWith(
                    fontSize: Responsive.getFontSize(context, 20),
                    color: AppColors.textDark,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              
              // Category icon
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
          
          SizedBox(height: Responsive.getSpacing(context, 12)),
          
          // Task description
          Text(
            AppStrings.officeProjectDescription,
            style: AppTextStyles.bodyLarge.copyWith(
              fontSize: Responsive.getFontSize(context, 14),
              color: AppColors.textMedium,
              height: 1.4,
            ),
          ),
          
          SizedBox(height: Responsive.getSpacing(context, 16)),
          
          // Bottom row with time and done button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Time
              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    size: Responsive.getIconSize(context, 16),
                    color: AppColors.primaryPurpleLight,
                  ),
                  SizedBox(width: Responsive.getSpacing(context, 6)),
                  Text(
                    AppStrings.taskTime,
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontSize: Responsive.getFontSize(context, 12),
                      color: AppColors.primaryPurpleLight,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              
              // Done button
              Container(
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
                  AppStrings.doneButton,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontSize: Responsive.getFontSize(context, 12),
                    color: AppColors.primaryPurpleLight,
                    fontWeight: FontWeight.w600,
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
