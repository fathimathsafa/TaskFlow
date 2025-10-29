import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/responsive.dart';

class TodoDetailsHeader extends StatelessWidget {
  const TodoDetailsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.textDark,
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
              color: AppColors.backgroundWhite,
            ),
          ),
          
          SizedBox(width: Responsive.getSpacing(context, 20)),
          
          // Title
          Expanded(
            child: Text(
              AppStrings.todoDetailsTitle,
              style: AppTextStyles.titleLarge.copyWith(
                fontSize: Responsive.getFontSize(context, 20),
                color: AppColors.backgroundWhite,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          // Placeholder for symmetry
          SizedBox(width: Responsive.getWidth(context, 10)),
        ],
      ),
    );
  }
}
