import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnboardingStepData extends Equatable {
  const OnboardingStepData({
    required this.reticleTitle,
    required this.reticleSubtitle,
    required this.reticleBadge,
    required this.headline,
    required this.description,
    required this.sampleVariant,
  });

  final String reticleTitle;
  final String reticleSubtitle;
  final String reticleBadge;
  final String headline;
  final String description;
  final int sampleVariant;

  @override
  List<Object?> get props => [
    reticleTitle,
    reticleSubtitle,
    reticleBadge,
    headline,
    description,
    sampleVariant,
  ];
}

class OnboardingState extends Equatable {
  const OnboardingState({this.currentPage = 0, this.steps = defaultSteps});

  final int currentPage;
  final List<OnboardingStepData> steps;

  bool get isLastPage => currentPage >= steps.length - 1;

  OnboardingState copyWith({int? currentPage}) {
    return OnboardingState(
      currentPage: currentPage ?? this.currentPage,
      steps: steps,
    );
  }

  @override
  List<Object?> get props => [currentPage, steps];

  static const List<OnboardingStepData> defaultSteps = [
    OnboardingStepData(
      reticleTitle: 'Surface Defect Detection',
      reticleSubtitle: 'Cracks · Spalling · Corrosion',
      reticleBadge: 'READY',
      headline: 'Inspect every wall with clinical precision.',
      description: 'Capture a wall photo to detect visible surface cracks, coating spalling / peeling, and surface corrosion in seconds.',
      sampleVariant: 0,
    ),
    OnboardingStepData(
      reticleTitle: 'Visible Surface Scope',
      reticleSubtitle: 'Surface-Only Inspection',
      reticleBadge: 'SAFE',
      headline: 'Transparent AI surface diagnostics.',
      description: 'WallScan AI evaluates visible surface conditions only and never claims to detect hidden pipes, wiring, or structural safety.',
      sampleVariant: 1,
    ),
    OnboardingStepData(
      reticleTitle: 'Offline-First Archive',
      reticleSubtitle: '100% On-Device',
      reticleBadge: 'PRIVATE',
      headline: 'Your inspections stay on your device.',
      description: 'No login or cloud account required. Review past wall scans anytime right from your inspection history.',
      sampleVariant: 3,
    ),
  ];
}

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(const OnboardingState());

  void setPage(int page) {
    if (page >= 0 && page < state.steps.length) {
      emit(state.copyWith(currentPage: page));
    }
  }

  void nextPage() {
    if (!state.isLastPage) {
      emit(state.copyWith(currentPage: state.currentPage + 1));
    }
  }
}
