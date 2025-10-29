import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/responsive.dart';

class CustomInputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool isMultiline;

  const CustomInputField({
    super.key,
    required this.label,
    required this.controller,
    required this.isMultiline,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            fontSize: Responsive.getFontSize(context, 14),
            color: AppColors.textDark,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: Responsive.getSpacing(context, 8)),
        Container(
          decoration: BoxDecoration(
            color: AppColors.backgroundWhite,
            borderRadius: BorderRadius.circular(
              Responsive.getBorderRadius(context, 12),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: Responsive.getElevation(context, 8),
                offset: Offset(0, Responsive.getSpacing(context, 2)),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            maxLines: isMultiline ? 3 : 1,
            style: AppTextStyles.bodyLarge.copyWith(
              fontSize: Responsive.getFontSize(context, 16),
              color: AppColors.textDark,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: Responsive.getPadding(
                context,
                all: 16,
              ),
              hintText: isMultiline ? AppStrings.descriptionHint : AppStrings.projectNameHint,
              hintStyle: AppTextStyles.bodyLarge.copyWith(
                fontSize: Responsive.getFontSize(context, 16),
                color: AppColors.textMedium,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
