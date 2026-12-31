import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'locale_repository.dart';

class LocaleState extends Equatable {
  const LocaleState({
    this.locale = const Locale('en'),
    this.isLoaded = false,
  });

  final Locale locale;
  final bool isLoaded;

  bool get isHindi => locale.languageCode == 'hi';
  bool get isEnglish => locale.languageCode == 'en';

  LocaleState copyWith({
    Locale? locale,
    bool? isLoaded,
  }) {
    return LocaleState(
      locale: locale ?? this.locale,
      isLoaded: isLoaded ?? this.isLoaded,
    );
  }

  @override
  List<Object?> get props => [locale, isLoaded];
}

/// Manages active app language (English or Hindi) with local persistence.
class LocaleCubit extends Cubit<LocaleState> {
  LocaleCubit({LocaleRepository? repository})
    : _repository = repository ?? LocaleRepository(),
      super(const LocaleState());

  final LocaleRepository _repository;

  Future<void> load() async {
    final saved = await _repository.loadLocale();
    if (isClosed) return;
    emit(LocaleState(locale: saved, isLoaded: true));
  }

  Future<void> setLocale(Locale locale) async {
    final normalized = locale.languageCode == 'hi'
        ? const Locale('hi')
        : const Locale('en');
    if (state.locale == normalized && state.isLoaded) return;
    emit(state.copyWith(locale: normalized, isLoaded: true));
    await _repository.saveLocale(normalized);
  }

  Future<void> toggleLanguage() {
    return setLocale(state.isHindi ? const Locale('en') : const Locale('hi'));
  }
}
