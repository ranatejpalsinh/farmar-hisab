import 'package:flutter/material.dart';

/// Responsive layout helpers for mobile, tablet, and desktop.
abstract final class Responsive {
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1024;

  static bool isMobile(BuildContext context) {
    return MediaQuery.sizeOf(context).width < mobileBreakpoint;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= mobileBreakpoint && width < tabletBreakpoint;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.sizeOf(context).width >= tabletBreakpoint;
  }

  /// Max content width to keep forms readable on larger screens.
  static double contentMaxWidth(BuildContext context) {
    if (isMobile(context)) return 480;
    if (isTablet(context)) return 600;
    return 720;
  }

  /// Horizontal padding that scales with screen size.
  static double horizontalPadding(BuildContext context) {
    if (isMobile(context)) return 16;
    if (isTablet(context)) return 24;
    return 32;
  }
}
