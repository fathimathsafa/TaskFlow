import 'package:flutter/material.dart';

class TaskItem {
  final String title;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;

  TaskItem({
    required this.title,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
  });
}