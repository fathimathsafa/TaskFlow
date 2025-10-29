import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive.dart';
import 'todo_card.dart';

class TodoDetailsContent extends StatelessWidget {
  const TodoDetailsContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.backgroundBlue.withOpacity(0.3),
            AppColors.backgroundYellow.withOpacity(0.2),
            AppColors.primaryPurpleLight.withOpacity(0.1),
          ],
        ),
      ),
      child: Padding(
        padding: Responsive.getPadding(
          context,
          horizontal: Responsive.isMobile(context) ? 20 : 40,
          top: Responsive.isMobile(context) ? 10 : 15,
        ),
        child: const TodoCard(),
      ),
    );
  }
}
