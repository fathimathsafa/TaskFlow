import 'package:flutter/material.dart';
import 'package:todolist/core/constants/blur_circle.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/responsive.dart';
import '../widgets/add_task_header.dart';
import '../widgets/add_task_form.dart';

class AddTaskPage extends StatelessWidget {
  const AddTaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: Stack(
        children: [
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
            top: Responsive.isMobile(context) ? 60 : 40,
            child: BlurCircle(
              diameter: Responsive.isMobile(context) ? 220 : 260,
              color: AppColors.dotBlue.withOpacity(0.5),
            ),
          ),
          Positioned(
            right: -60,
            bottom: Responsive.isMobile(context) ? 140 : 160,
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
            child: Column(
              children: const [
                AddTaskHeader(),
                Expanded(child: AddTaskForm()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}



