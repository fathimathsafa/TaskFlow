import 'package:flutter/material.dart';

class Responsive {
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1024;
  static const double desktopBreakpoint = 1440;

  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < mobileBreakpoint;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobileBreakpoint && width < tabletBreakpoint;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= tabletBreakpoint;
  }

  static bool isSmallScreen(BuildContext context) {
    return MediaQuery.of(context).size.width < 400;
  }

  static bool isLargeScreen(BuildContext context) {
    return MediaQuery.of(context).size.width > 1200;
  }

  // Get responsive width percentage
  static double getWidth(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.width * (percentage / 100);
  }

  // Get responsive height percentage
  static double getHeight(BuildContext context, double percentage) {
    return MediaQuery.of(context).size.height * (percentage / 100);
  }

  // Get responsive font size
  static double getFontSize(BuildContext context, double baseFontSize) {
    final width = MediaQuery.of(context).size.width;
    
    if (isSmallScreen(context)) {
      return baseFontSize * 0.8;
    } else if (isMobile(context)) {
      return baseFontSize;
    } else if (isTablet(context)) {
      return baseFontSize * 1.2;
    } else {
      return baseFontSize * 1.4;
    }
  }

  // Get responsive padding
  static EdgeInsets getPadding(BuildContext context, {
    double? all,
    double? horizontal,
    double? vertical,
    double? top,
    double? bottom,
    double? left,
    double? right,
  }) {
    final width = MediaQuery.of(context).size.width;
    double multiplier = 1.0;

    if (isSmallScreen(context)) {
      multiplier = 0.7;
    } else if (isMobile(context)) {
      multiplier = 1.0;
    } else if (isTablet(context)) {
      multiplier = 1.3;
    } else {
      multiplier = 1.6;
    }

    return EdgeInsets.only(
      top: (top ?? vertical ?? all ?? 0) * multiplier,
      bottom: (bottom ?? vertical ?? all ?? 0) * multiplier,
      left: (left ?? horizontal ?? all ?? 0) * multiplier,
      right: (right ?? horizontal ?? all ?? 0) * multiplier,
    );
  }

  // Get responsive margin
  static EdgeInsets getMargin(BuildContext context, {
    double? all,
    double? horizontal,
    double? vertical,
    double? top,
    double? bottom,
    double? left,
    double? right,
  }) {
    final width = MediaQuery.of(context).size.width;
    double multiplier = 1.0;

    if (isSmallScreen(context)) {
      multiplier = 0.7;
    } else if (isMobile(context)) {
      multiplier = 1.0;
    } else if (isTablet(context)) {
      multiplier = 1.3;
    } else {
      multiplier = 1.6;
    }

    return EdgeInsets.only(
      top: (top ?? vertical ?? all ?? 0) * multiplier,
      bottom: (bottom ?? vertical ?? all ?? 0) * multiplier,
      left: (left ?? horizontal ?? all ?? 0) * multiplier,
      right: (right ?? horizontal ?? all ?? 0) * multiplier,
    );
  }

  // Get responsive spacing
  static double getSpacing(BuildContext context, double baseSpacing) {
    final width = MediaQuery.of(context).size.width;
    
    if (isSmallScreen(context)) {
      return baseSpacing * 0.7;
    } else if (isMobile(context)) {
      return baseSpacing;
    } else if (isTablet(context)) {
      return baseSpacing * 1.3;
    } else {
      return baseSpacing * 1.6;
    }
  }

  // Get responsive icon size
  static double getIconSize(BuildContext context, double baseSize) {
    final width = MediaQuery.of(context).size.width;
    
    if (isSmallScreen(context)) {
      return baseSize * 0.8;
    } else if (isMobile(context)) {
      return baseSize;
    } else if (isTablet(context)) {
      return baseSize * 1.2;
    } else {
      return baseSize * 1.4;
    }
  }

  // Get responsive container size
  static Size getContainerSize(BuildContext context, {
    required double widthPercentage,
    required double heightPercentage,
  }) {
    final screenSize = MediaQuery.of(context).size;
    return Size(
      screenSize.width * (widthPercentage / 100),
      screenSize.height * (heightPercentage / 100),
    );
  }

  // Get responsive border radius
  static double getBorderRadius(BuildContext context, double baseRadius) {
    final width = MediaQuery.of(context).size.width;
    
    if (isSmallScreen(context)) {
      return baseRadius * 0.8;
    } else if (isMobile(context)) {
      return baseRadius;
    } else if (isTablet(context)) {
      return baseRadius * 1.2;
    } else {
      return baseRadius * 1.4;
    }
  }

  // Get responsive elevation
  static double getElevation(BuildContext context, double baseElevation) {
    final width = MediaQuery.of(context).size.width;
    
    if (isSmallScreen(context)) {
      return baseElevation * 0.5;
    } else if (isMobile(context)) {
      return baseElevation;
    } else if (isTablet(context)) {
      return baseElevation * 1.5;
    } else {
      return baseElevation * 2.0;
    }
  }

  // Get responsive grid columns
  static int getGridColumns(BuildContext context) {
    if (isMobile(context)) {
      return 1;
    } else if (isTablet(context)) {
      return 2;
    } else {
      return 3;
    }
  }

  // Get responsive aspect ratio
  static double getAspectRatio(BuildContext context) {
    if (isMobile(context)) {
      return 16 / 9;
    } else if (isTablet(context)) {
      return 4 / 3;
    } else {
      return 16 / 10;
    }
  }

  // Get responsive safe area padding
  static EdgeInsets getSafeAreaPadding(BuildContext context) {
    return MediaQuery.of(context).padding;
  }

  // Get responsive viewport height (excluding safe areas)
  static double getViewportHeight(BuildContext context) {
    return MediaQuery.of(context).size.height - 
           MediaQuery.of(context).padding.top - 
           MediaQuery.of(context).padding.bottom;
  }

  // Get responsive viewport width (excluding safe areas)
  static double getViewportWidth(BuildContext context) {
    return MediaQuery.of(context).size.width - 
           MediaQuery.of(context).padding.left - 
           MediaQuery.of(context).padding.right;
  }
}
