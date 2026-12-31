import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

/// Persists the selected app locale ('en' or 'hi') locally using path_provider.
class LocaleRepository {
  static const String _fileName = 'wallscan_locale.txt';
  static const List<String> supportedCodes = ['en', 'hi'];

  Future<File> _getFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}${Platform.pathSeparator}$_fileName');
  }

  Future<Locale> loadLocale() async {
    try {
      final file = await _getFile();
      if (await file.exists()) {
        final code = (await file.readAsString()).trim().toLowerCase();
        if (supportedCodes.contains(code)) {
          return Locale(code);
        }
      }
    } catch (_) {
      // Fallback to English if local storage cannot be read.
    }
    return const Locale('en');
  }

  Future<void> saveLocale(Locale locale) async {
    final code = supportedCodes.contains(locale.languageCode)
        ? locale.languageCode
        : 'en';
    try {
      final file = await _getFile();
      await file.writeAsString(code, flush: true);
    } catch (_) {
      // Keep UI responsive if disk write fails.
    }
  }
}
