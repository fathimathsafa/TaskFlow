
import 'package:flutter/material.dart';
import 'package:todolist/core/constants/app_colors.dart';

class HomeEmpty extends StatelessWidget {
  const HomeEmpty();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.checklist, size: 64, color: AppColors.primaryPurple),
          const SizedBox(height: 16),
          const Text('No todos yet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark)),
          const SizedBox(height: 8),
          const Text('Tap the + button to add your first todo', style: TextStyle(color: AppColors.textMedium), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}