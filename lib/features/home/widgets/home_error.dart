import 'package:flutter/material.dart';
import 'package:todolist/core/constants/app_colors.dart';

class HomeError extends StatelessWidget {
  final Future<void> Function() onRetry;
  final String message;
  const HomeError({required this.onRetry, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: AppColors.textMedium),
          const SizedBox(height: 16),
          Text('Error: $message', style: const TextStyle(color: AppColors.textMedium), textAlign: TextAlign.center),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}