/// Template for local private configuration.
/// Copy this file to `private_scan_config.dart` and fill in your real values.
/// `private_scan_config.dart` is ignored by `.gitignore`.
abstract final class PrivateScanConfig {
  static const String geminiApiKey = 'YOUR_GEMINI_API_KEY';
  static const String geminiModel = 'gemini-3.5-flash-lite';
  static const int maxDeviceScans = 5;
}
