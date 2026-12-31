import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../features/settings/data/repositories/isar_settings_repository.dart';

enum SplashStatus { initializing, ready }

class SplashState extends Equatable {
  const SplashState({
    this.status = SplashStatus.initializing,
    this.progress = 0.0,
    this.routeToHome = false,
    this.splashSeen = false,
    this.navigatedAway = false,
  });

  final SplashStatus status;
  final double progress;
  final bool routeToHome;
  final bool splashSeen;
  final bool navigatedAway;

  SplashState copyWith({
    SplashStatus? status,
    double? progress,
    bool? routeToHome,
    bool? splashSeen,
    bool? navigatedAway,
  }) {
    return SplashState(
      status: status ?? this.status,
      progress: progress ?? this.progress,
      routeToHome: routeToHome ?? this.routeToHome,
      splashSeen: splashSeen ?? this.splashSeen,
      navigatedAway: navigatedAway ?? this.navigatedAway,
    );
  }

  @override
  List<Object?> get props => [
    status,
    progress,
    routeToHome,
    splashSeen,
    navigatedAway,
  ];
}

class SplashCubit extends Cubit<SplashState> {
  SplashCubit({SettingsRepository? settingsRepository})
    : _settingsRepository = settingsRepository ?? SettingsRepository(),
      super(const SplashState());

  final SettingsRepository _settingsRepository;

  Future<void> initialize() async {
    emit(const SplashState(status: SplashStatus.initializing, progress: 0.45));
    _prefetchLaunchFlags();
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (isClosed) return;
    emit(state.copyWith(status: SplashStatus.ready, progress: 1.0));
  }

  Future<void> _prefetchLaunchFlags() async {
    try {
      final onboardingDone = await _settingsRepository
          .hasCompletedOnboarding();
      if (isClosed) return;
      emit(state.copyWith(routeToHome: onboardingDone));
      final seen = await _settingsRepository.hasSeenSplash();
      if (isClosed) return;
      emit(state.copyWith(splashSeen: seen));
    } catch (_) {
    }
  }

  Future<void> markSplashSeen() async {
    emit(state.copyWith(splashSeen: true));
    try {
      await _settingsRepository.markSplashSeen();
    } catch (_) {
    }
  }

  void markNavigatedAway() {
    if (state.navigatedAway) return;
    emit(state.copyWith(navigatedAway: true));
  }
}
