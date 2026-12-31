import 'package:flutter/material.dart';

/// Named routes for all 12 WallScan AI screens.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String cameraScanner = '/camera-scanner';
  static const String gallerySelection = '/gallery-selection';
  static const String imagePreview = '/image-preview';
  static const String aiAnalysis = '/ai-analysis';
  static const String scanResults = '/scan-results';
  static const String scanDetails = '/scan-details';
  static const String scanHistory = '/scan-history';
  static const String aboutPrivacy = '/about-privacy';
}

/// Smooth surface-enter page transition matching Stitch motion specs (240ms).
Route<T> buildAppRoute<T>(Widget page, RouteSettings settings) {
  return PageRouteBuilder<T>(
    settings: settings,
    transitionDuration: const Duration(milliseconds: 240),
    reverseTransitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      return FadeTransition(opacity: curved, child: child);
    },
  );
}
