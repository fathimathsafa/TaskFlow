import 'package:flutter/material.dart';

class OnboardingIllustration extends StatelessWidget {
  const OnboardingIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: double.infinity,
      child: Stack(
        children: [
          // Background gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white,
                  Colors.blue.shade50,
                  Colors.green.shade50,
                  Colors.yellow.shade50,
                ],
              ),
            ),
          ),
          // Floating dots
          _buildFloatingDots(),
          // Main character image
          Center(
            child: Container(
              height: 250,
              width: 200,
              child: Image.asset(
                'assets/1b7a57668ed43466a8609149bb2a70367dccb4dc.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
          // Floating elements
          _buildFloatingElements(),
        ],
      ),
    );
  }

  Widget _buildFloatingDots() {
    return Positioned.fill(
      child: CustomPaint(
        painter: FloatingDotsPainter(),
      ),
    );
  }

  Widget _buildFloatingElements() {
    return Positioned.fill(
      child: CustomPaint(
        painter: FloatingElementsPainter(),
      ),
    );
  }
}

class FloatingDotsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final dotPaint = Paint()..style = PaintingStyle.fill;
    
    final dots = [
      Offset(size.width * 0.1, size.height * 0.2),
      Offset(size.width * 0.9, size.height * 0.15),
      Offset(size.width * 0.15, size.height * 0.8),
      Offset(size.width * 0.85, size.height * 0.7),
      Offset(size.width * 0.3, size.height * 0.1),
      Offset(size.width * 0.7, size.height * 0.9),
    ];

    final colors = [Colors.pink.shade200, Colors.blue.shade200, Colors.yellow.shade200, Colors.purple.shade200];
    
    for (int i = 0; i < dots.length; i++) {
      dotPaint.color = colors[i % colors.length];
      canvas.drawCircle(dots[i], 4, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class FloatingElementsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    
    // Stopwatch
    paint.color = Colors.blue.shade300;
    canvas.drawOval(
      Rect.fromCenter(center: Offset(size.width * 0.2, size.height * 0.3), width: 30, height: 30),
      paint,
    );

    // Calendar
    paint.color = Colors.blue.shade300;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(size.width * 0.8, size.height * 0.25), width: 35, height: 30),
        const Radius.circular(4),
      ),
      paint,
    );

    // Task cards
    final cardColors = [Colors.green.shade300, Colors.pink.shade300, Colors.blue.shade300];
    for (int i = 0; i < 3; i++) {
      paint.color = cardColors[i];
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(size.width * 0.75, size.height * 0.6 + i * 15),
            width: 50,
            height: 12,
          ),
          const Radius.circular(6),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
