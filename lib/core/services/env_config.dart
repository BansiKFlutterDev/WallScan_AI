import 'package:flutter/services.dart' show rootBundle;

/// Lightweight `.env` loader using Flutter's bundled assets (no extra package).
///
/// Values passed via `--dart-define` / `--dart-define-from-file` still take
/// priority over entries read from `.env`.
abstract final class EnvConfig {
  static final Map<String, String> _values = <String, String>{};

  static Future<void> load({String assetPath = '.env'}) async {
    try {
      final raw = await rootBundle.loadString(assetPath);
      for (final line in raw.split('\n')) {
        final trimmed = line.trim();
        if (trimmed.isEmpty || trimmed.startsWith('#')) continue;
        final eqIndex = trimmed.indexOf('=');
        if (eqIndex <= 0) continue;
        final key = trimmed.substring(0, eqIndex).trim();
        var value = trimmed.substring(eqIndex + 1).trim();
        if (value.length >= 2 &&
            ((value.startsWith('"') && value.endsWith('"')) ||
                (value.startsWith("'") && value.endsWith("'")))) {
          value = value.substring(1, value.length - 1);
        }
        if (key.isNotEmpty) {
          _values[key] = value;
        }
      }
    } catch (_) {
      // Keep app startup safe if `.env` is absent (e.g., when using --dart-define).
    }
  }

  static String get(String key, {String fallback = ''}) {
    final fromEnv = _values[key];
    if (fromEnv != null && fromEnv.isNotEmpty) return fromEnv;
    return fallback;
  }

  static int getInt(String key, {int fallback = 0}) {
    final raw = _values[key];
    if (raw == null || raw.isEmpty) return fallback;
    return int.tryParse(raw.trim()) ?? fallback;
  }
}
