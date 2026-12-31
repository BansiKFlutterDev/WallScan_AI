import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../features/settings/data/repositories/isar_settings_repository.dart';

enum SplashStatus { initializing, ready }

class SplashState extends Equatable {
  const SplashState({
    this.status = SplashStatus.initializing,
    this.progress = 0.0,
    this.routeToHome = false,
  });

  final SplashStatus status;
  final double progress;
  final bool routeToHome;

  SplashState copyWith({
    SplashStatus? status,
    double? progress,
    bool? routeToHome,
  }) {
    return SplashState(
      status: status ?? this.status,
      progress: progress ?? this.progress,
      routeToHome: routeToHome ?? this.routeToHome,
    );
  }

  @override
  List<Object?> get props => [status, progress, routeToHome];
}

class SplashCubit extends Cubit<SplashState> {
  SplashCubit({SettingsRepository? settingsRepository})
    : _settingsRepository = settingsRepository ?? SettingsRepository(),
      super(const SplashState());

  final SettingsRepository _settingsRepository;

  Future<void> initialize() async {
    emit(const SplashState(status: SplashStatus.initializing, progress: 0.45));
    _prefetchOnboardingFlag();
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (isClosed) return;
    emit(state.copyWith(status: SplashStatus.ready, progress: 1.0));
  }

  Future<void> _prefetchOnboardingFlag() async {
    try {
      final completed = await _settingsRepository.hasCompletedOnboarding();
      if (isClosed) return;
      emit(state.copyWith(routeToHome: completed));
    } catch (_) {
    }
  }
}
