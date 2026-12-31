import 'package:flutter/material.dart';

/// Centralized color tokens from the WallScan AI Google Stitch Design System.
abstract final class AppColors {
  // Primary & Navy Surfaces
  static const Color primary = Color(0xFF0A192F);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFF112240);
  static const Color onPrimaryContainer = Color(0xFFA8C0E0);

  static const Color navyDeep = Color(0xFF06101F);
  static const Color navySurface = Color(0xFF112240);
  static const Color navyElevated = Color(0xFF1A3055);

  // Teal & Turquoise Accents
  static const Color secondary = Color(0xFF0F766E);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFCCFBF1);
  static const Color onSecondaryContainer = Color(0xFF0F4C46);

  static const Color tertiary = Color(0xFF0D9488);
  static const Color tertiaryContainer = Color(0xFF99F6E4);
  static const Color onTertiaryContainer = Color(0xFF064E47);

  static const Color turquoise = Color(0xFF06D6A0);
  static const Color onTurquoise = Color(0xFF062019);
  static const Color electricTeal = Color(0xFF00E5CC);
  static const Color onElectricTeal = Color(0xFF042220);

  // Light Content Surfaces
  static const Color surface = Color(0xFFF7F9FC);
  static const Color onSurface = Color(0xFF0A192F);
  static const Color surfaceDim = Color(0xFFE2E8F0);
  static const Color surfaceBright = Color(0xFFFFFFFF);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF1F5F9);
  static const Color surfaceContainer = Color(0xFFE8EEF6);
  static const Color surfaceContainerHigh = Color(0xFFDCE5F2);
  static const Color surfaceContainerHighest = Color(0xFFCFDCEB);
  static const Color onSurfaceVariant = Color(0xFF475569);

  static const Color outline = Color(0xFF64748B);
  static const Color outlineVariant = Color(0xFFCBD5E1);

  // Semantic Severity Status
  static const Color error = Color(0xFFDC2626);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFEE2E2);
  static const Color onErrorContainer = Color(0xFF991B1B);

  static const Color warning = Color(0xFFB45309);
  static const Color onWarning = Color(0xFFFFFFFF);
  static const Color warningContainer = Color(0xFFFEF3C7);
  static const Color onWarningContainer = Color(0xFF78350F);

  static const Color success = Color(0xFF047857);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xFFD1FAE5);
  static const Color onSuccessContainer = Color(0xFF064E3B);
}
