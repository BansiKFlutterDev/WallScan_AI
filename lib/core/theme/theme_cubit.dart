import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_provider/path_provider.dart';

class ThemeState extends Equatable {
  const ThemeState({
    this.themeMode = ThemeMode.light,
    this.isLoaded = false,
  });

  final ThemeMode themeMode;
  final bool isLoaded;

  bool get isDark => themeMode == ThemeMode.dark;
  bool get isLight => themeMode == ThemeMode.light;

  ThemeState copyWith({
    ThemeMode? themeMode,
    bool? isLoaded,
  }) {
    return ThemeState(
      themeMode: themeMode ?? this.themeMode,
      isLoaded: isLoaded ?? this.isLoaded,
    );
  }

  @override
  List<Object?> get props => [themeMode, isLoaded];
}

/// Manages Black (Dark) and White (Light) theme with on-device persistence.
class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(const ThemeState());

  static const String _fileName = 'wallscan_theme_mode.txt';

  Future<File> _getFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}${Platform.pathSeparator}$_fileName');
  }

  Future<void> load() async {
    try {
      final file = await _getFile();
      if (await file.exists()) {
        final raw = (await file.readAsString()).trim().toLowerCase();
        if (isClosed) return;
        emit(
          ThemeState(
            themeMode: raw == 'dark' ? ThemeMode.dark : ThemeMode.light,
            isLoaded: true,
          ),
        );
        return;
      }
    } catch (_) {
      // Fallback to light theme on read error.
    }
    if (isClosed) return;
    emit(state.copyWith(isLoaded: true));
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final normalized = mode == ThemeMode.dark ? ThemeMode.dark : ThemeMode.light;
    if (state.themeMode == normalized && state.isLoaded) return;
    emit(state.copyWith(themeMode: normalized, isLoaded: true));
    try {
      final file = await _getFile();
      await file.writeAsString(
        normalized == ThemeMode.dark ? 'dark' : 'light',
        flush: true,
      );
    } catch (_) {
      // Keep UI state responsive if persistence fails.
    }
  }

  Future<void> toggleTheme() =>
      setThemeMode(state.isDark ? ThemeMode.light : ThemeMode.dark);
}
