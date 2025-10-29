import 'package:flutter/material.dart';

class BlurCircle extends StatelessWidget {
  final double diameter;
  final Color color;

  const BlurCircle({required this.diameter, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [
          // Large blur to create a soft glow effect
          BoxShadow(
            color: color,
            blurRadius: diameter * 0.6,
            spreadRadius: diameter * 0.15,
          ),
        ],
      ),
    );
  }
}