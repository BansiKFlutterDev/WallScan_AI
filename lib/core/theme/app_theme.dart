import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'app_spacing.dart';

/// Centralized ThemeData and typography tokens for WallScan AI.
abstract final class AppTheme {
  static ThemeData get lightTheme {
    final baseTextTheme = GoogleFonts.instrumentSansTextTheme();

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.surface,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        primaryContainer: AppColors.primaryContainer,
        onPrimaryContainer: AppColors.onPrimaryContainer,
        secondary: AppColors.secondary,
        onSecondary: AppColors.onSecondary,
        secondaryContainer: AppColors.secondaryContainer,
        onSecondaryContainer: AppColors.onSecondaryContainer,
        tertiary: AppColors.tertiary,
        onTertiary: AppColors.onPrimary,
        tertiaryContainer: AppColors.tertiaryContainer,
        onTertiaryContainer: AppColors.onTertiaryContainer,
        error: AppColors.error,
        onError: AppColors.onError,
        errorContainer: AppColors.errorContainer,
        onErrorContainer: AppColors.onErrorContainer,
        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        onSurfaceVariant: AppColors.onSurfaceVariant,
        outline: AppColors.outline,
        outlineVariant: AppColors.outlineVariant,
      ),
      textTheme: baseTextTheme.copyWith(
        displayLarge: GoogleFonts.redHatText(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          height: 38 / 32,
          letterSpacing: -0.6,
          color: AppColors.onSurface,
        ),
        headlineLarge: GoogleFonts.redHatText(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          height: 32 / 26,
          letterSpacing: -0.4,
          color: AppColors.onSurface,
        ),
        headlineMedium: GoogleFonts.redHatText(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          height: 28 / 22,
          letterSpacing: -0.3,
          color: AppColors.onSurface,
        ),
        titleLarge: GoogleFonts.redHatText(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          height: 22 / 17,
          letterSpacing: -0.1,
          color: AppColors.onSurface,
        ),
        titleMedium: GoogleFonts.instrumentSans(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          height: 20 / 15,
          color: AppColors.onSurface,
        ),
        bodyLarge: GoogleFonts.instrumentSans(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 24 / 16,
          color: AppColors.onSurface,
        ),
        bodyMedium: GoogleFonts.instrumentSans(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 20 / 14,
          color: AppColors.onSurfaceVariant,
        ),
        labelLarge: GoogleFonts.instrumentSans(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          height: 18 / 14,
          letterSpacing: 0.1,
          color: AppColors.onSurface,
        ),
        labelMedium: GoogleFonts.instrumentSans(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          height: 16 / 12,
          letterSpacing: 0.3,
          color: AppColors.onSurfaceVariant,
        ),
        labelSmall: GoogleFonts.instrumentSans(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          height: 14 / 12,
          letterSpacing: 0.4,
          color: AppColors.onSurfaceVariant,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceContainerLowest,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.xl),
          side: const BorderSide(color: AppColors.surfaceContainer),
        ),
        margin: EdgeInsets.zero,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.redHatText(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: AppColors.onSurface,
        ),
        iconTheme: const IconThemeData(color: AppColors.onSurface),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.gutterXl,
            vertical: AppSpacing.gutterLg,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    final baseTextTheme = GoogleFonts.instrumentSansTextTheme(
      ThemeData.dark().textTheme,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.navyDeep,
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: AppColors.electricTeal,
        onPrimary: AppColors.onElectricTeal,
        primaryContainer: AppColors.navySurface,
        onPrimaryContainer: AppColors.onPrimaryContainer,
        secondary: AppColors.electricTeal,
        onSecondary: AppColors.onElectricTeal,
        secondaryContainer: AppColors.navyElevated,
        onSecondaryContainer: AppColors.electricTeal,
        tertiary: AppColors.turquoise,
        onTertiary: AppColors.onTurquoise,
        tertiaryContainer: AppColors.navyElevated,
        onTertiaryContainer: AppColors.turquoise,
        error: AppColors.error,
        onError: AppColors.onError,
        errorContainer: Color(0xFF451A1A),
        onErrorContainer: Color(0xFFFCA5A5),
        surface: AppColors.navyDeep,
        onSurface: AppColors.onPrimary,
        onSurfaceVariant: AppColors.onPrimaryContainer,
        outline: AppColors.navyElevated,
        outlineVariant: Color(0xFF23385A),
      ),
      textTheme: baseTextTheme.copyWith(
        displayLarge: GoogleFonts.redHatText(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          height: 38 / 32,
          letterSpacing: -0.6,
          color: AppColors.onPrimary,
        ),
        headlineLarge: GoogleFonts.redHatText(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          height: 32 / 26,
          letterSpacing: -0.4,
          color: AppColors.onPrimary,
        ),
        headlineMedium: GoogleFonts.redHatText(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          height: 28 / 22,
          letterSpacing: -0.3,
          color: AppColors.onPrimary,
        ),
        titleLarge: GoogleFonts.redHatText(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          height: 22 / 17,
          letterSpacing: -0.1,
          color: AppColors.onPrimary,
        ),
        titleMedium: GoogleFonts.instrumentSans(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          height: 20 / 15,
          color: AppColors.onPrimary,
        ),
        bodyLarge: GoogleFonts.instrumentSans(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 24 / 16,
          color: AppColors.onPrimary,
        ),
        bodyMedium: GoogleFonts.instrumentSans(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 20 / 14,
          color: AppColors.onPrimaryContainer,
        ),
        labelLarge: GoogleFonts.instrumentSans(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          height: 18 / 14,
          letterSpacing: 0.1,
          color: AppColors.onPrimary,
        ),
        labelMedium: GoogleFonts.instrumentSans(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          height: 16 / 12,
          letterSpacing: 0.3,
          color: AppColors.onPrimaryContainer,
        ),
        labelSmall: GoogleFonts.instrumentSans(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          height: 14 / 12,
          letterSpacing: 0.4,
          color: AppColors.onPrimaryContainer,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.navySurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.xl),
          side: const BorderSide(color: AppColors.navyElevated),
        ),
        margin: EdgeInsets.zero,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.redHatText(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: AppColors.onPrimary,
        ),
        iconTheme: const IconThemeData(color: AppColors.onPrimary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.electricTeal,
          foregroundColor: AppColors.onElectricTeal,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.gutterXl,
            vertical: AppSpacing.gutterLg,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
        ),
      ),
    );
  }

  /// Tabular monospace style for telemetry, measurements, and scan IDs.
  static TextStyle monoMd({Color color = AppColors.onSurface}) =>
      GoogleFonts.sourceCodePro(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        height: 18 / 13,
        color: color,
        fontFeatures: const [FontFeature.tabularFigures()],
      );

  static TextStyle monoSm({Color color = AppColors.onSurfaceVariant}) =>
      GoogleFonts.sourceCodePro(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        height: 14 / 12,
        letterSpacing: 0.2,
        color: color,
        fontFeatures: const [FontFeature.tabularFigures()],
      );
}

/// Convenience BuildContext getters for adaptive Light (White) & Dark (Black) surfaces.
extension AppThemeX on BuildContext {
  bool get isDarkTheme => Theme.of(this).brightness == Brightness.dark;
  Color get scaffoldBg =>
      isDarkTheme ? AppColors.navyDeep : AppColors.surface;
  Color get cardBg =>
      isDarkTheme ? AppColors.navySurface : AppColors.surfaceContainerLowest;
  Color get cardBorder =>
      isDarkTheme ? AppColors.navyElevated : AppColors.surfaceContainer;
  Color get softBorder =>
      isDarkTheme ? AppColors.navyElevated : AppColors.outlineVariant;
  Color get chipBg =>
      isDarkTheme ? AppColors.navySurface : AppColors.surfaceContainerLowest;
  Color get subtleSurface =>
      isDarkTheme ? AppColors.navyElevated : AppColors.surfaceContainer;
  Color get primaryInk =>
      isDarkTheme ? AppColors.onPrimary : AppColors.onSurface;
  Color get mutedInk =>
      isDarkTheme ? AppColors.onPrimaryContainer : AppColors.onSurfaceVariant;
  Color get accentColor =>
      isDarkTheme ? AppColors.electricTeal : AppColors.secondary;
}
