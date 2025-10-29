import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/responsive.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Profile Picture
        Container(
          width: Responsive.getWidth(context, 15),
          height: Responsive.getWidth(context, 15),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryPurpleLight,
            image: const DecorationImage(
              image: AssetImage('assets/1b7a57668ed43466a8609149bb2a70367dccb4dc.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        
        SizedBox(width: Responsive.getSpacing(context, 15)),
        
        // Greeting and Name
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.helloGreeting,
                style: AppTextStyles.bodyMedium.copyWith(
                  fontSize: Responsive.getFontSize(context, 16),
                  color: AppColors.textMedium,
                ),
              ),
              Text(
                AppStrings.userName,
                style: AppTextStyles.titleLarge.copyWith(
                  fontSize: Responsive.getFontSize(context, 20),
                  color: AppColors.textDark,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        
        // Notification Bell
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
    );
  }
}
