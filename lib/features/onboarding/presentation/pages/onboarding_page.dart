import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todolist/features/home/page/home_page.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/responsive.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  bool _isLoading = false;

  Future<void> _completeOnboarding() async {
    setState(() {
      _isLoading = true;
    });

    // Save onboarding completion
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppStrings.onboardingCompletedKey, true);

    setState(() {
      _isLoading = false;
    });

    // Navigate to todo list
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OnboardingBackground(
        child: SafeArea(
          child: Column(
            children: [
              const OnboardingIllustration(),
              const OnboardingContent(),
              OnboardingButton(
                onPressed: _completeOnboarding,
                isLoading: _isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OnboardingBackground extends StatelessWidget {
  final Widget child;
  
  const OnboardingBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.backgroundWhite,
            AppColors.backgroundBlue,
            AppColors.backgroundGreen,
            AppColors.backgroundYellow,
          ],
        ),
      ),
      child: child,
    );
  }
}

class OnboardingIllustration extends StatelessWidget {
  const OnboardingIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: Responsive.isMobile(context) ? 2 : 3,
      child: Stack(
        children: [
          // Floating dots
          const FloatingDots(),
          // Main character image
          Center(
            child: Container(
              height: Responsive.getHeight(context, Responsive.isMobile(context) ? 25 : 30),
              width: Responsive.getWidth(context, Responsive.isMobile(context) ? 50 : 40),
              child: Image.asset(
                'assets/1b7a57668ed43466a8609149bb2a70367dccb4dc.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
          // Floating elements
          const FloatingElements(),
        ],
      ),
    );
  }
}

class FloatingDots extends StatelessWidget {
  const FloatingDots({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: CustomPaint(
        painter: FloatingDotsPainter(context: context),
      ),
    );
  }
}

class FloatingElements extends StatelessWidget {
  const FloatingElements({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: CustomPaint(
        painter: FloatingElementsPainter(context: context),
      ),
    );
  }
}

class OnboardingContent extends StatelessWidget {
  const OnboardingContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: Responsive.isMobile(context) ? 1 : 2,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            AppStrings.onboardingTitle,
            style: AppTextStyles.onboardingTitle.copyWith(
              fontSize: Responsive.getFontSize(context, 28),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: Responsive.getSpacing(context, 20)),
          Padding(
            padding: Responsive.getPadding(
              context,
              horizontal: Responsive.isMobile(context) ? 40 : 60,
            ),
            child: Text(
              AppStrings.onboardingDescription,
              style: AppTextStyles.onboardingDescription.copyWith(
                fontSize: Responsive.getFontSize(context, 16),
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;

  const OnboardingButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Responsive.getPadding(
        context,
        bottom: 40,
      ),
      child: Container(
        width: double.infinity,
        margin: Responsive.getMargin(
          context,
          horizontal: Responsive.isMobile(context) ? 40 : 60,
        ),
        child: ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            padding: Responsive.getPadding(
              context,
              vertical: Responsive.isMobile(context) ? 16 : 20,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                Responsive.getBorderRadius(context, 25),
              ),
            ),
            elevation: Responsive.getElevation(context, 0),
          ),
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  AppColors.buttonGradientStart,
                  AppColors.buttonGradientEnd,
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.all(
                Radius.circular(Responsive.getBorderRadius(context, 25)),
              ),
            ),
            padding: Responsive.getPadding(
              context,
              vertical: Responsive.isMobile(context) ? 16 : 20,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isLoading)
                  SizedBox(
                    width: Responsive.getIconSize(context, 20),
                    height: Responsive.getIconSize(context, 20),
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                else ...[
                  Text(
                    AppStrings.letsStartButton,
                    style: AppTextStyles.onboardingButton.copyWith(
                      fontSize: Responsive.getFontSize(context, 16),
                    ),
                  ),
                  SizedBox(width: Responsive.getSpacing(context, 8)),
                  Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: Responsive.getIconSize(context, 20),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FloatingDotsPainter extends CustomPainter {
  final BuildContext context;
  
  const FloatingDotsPainter({required this.context});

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

    final colors = [
      AppColors.dotPink,
      AppColors.dotBlue,
      AppColors.dotYellow,
      AppColors.dotPurple,
    ];
    
    final dotSize = Responsive.isMobile(context) ? 4.0 : 6.0;
    
    for (int i = 0; i < dots.length; i++) {
      dotPaint.color = colors[i % colors.length];
      canvas.drawCircle(dots[i], dotSize, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class FloatingElementsPainter extends CustomPainter {
  final BuildContext context;
  
  const FloatingElementsPainter({required this.context});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    
    final scaleFactor = Responsive.isMobile(context) ? 1.0 : 1.3;
    
    // Stopwatch
    paint.color = AppColors.dotBlue;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.2, size.height * 0.3), 
        width: 30 * scaleFactor, 
        height: 30 * scaleFactor
      ),
      paint,
    );

    // Calendar
    paint.color = AppColors.dotBlue;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(size.width * 0.8, size.height * 0.25), 
          width: 35 * scaleFactor, 
          height: 30 * scaleFactor
        ),
        Radius.circular(4 * scaleFactor),
      ),
      paint,
    );

    // Task cards
    final cardColors = [AppColors.backgroundGreen, AppColors.dotPink, AppColors.dotBlue];
    for (int i = 0; i < 3; i++) {
      paint.color = cardColors[i];
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(size.width * 0.75, size.height * 0.6 + i * 15 * scaleFactor),
            width: 50 * scaleFactor,
            height: 12 * scaleFactor,
          ),
          Radius.circular(6 * scaleFactor),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


