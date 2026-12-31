/// Application-wide constants and AI safety disclosures.
abstract final class AppConstants {
  static const String appName = 'WallScan AI';
  static const String appVersion = '1.0.0';
  static const String engineTag = 'WALLSCAN AI';
  static const String sensorTag = 'SURFACE SCAN';

  static const String sampleBannerLabel =
      'SAMPLE DEMO ANALYSIS · VISIBLE SURFACE ONLY';
  static const String safetyDisclaimer =
      'WallScan AI inspects visible wall surfaces only. It does not detect '
      'hidden structural damage, internal pipes, or electrical wiring, and '
      'does not certify structural safety.';

  static const String pdfPhaseNotice =
      'PDF report generation will be enabled in Phase 2.';
}
