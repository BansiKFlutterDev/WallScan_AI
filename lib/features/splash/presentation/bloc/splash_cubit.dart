import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum SplashStatus { initializing, ready }

class SplashState extends Equatable {
  const SplashState({
    this.status = SplashStatus.initializing,
    this.progress = 0.0,
  });

  final SplashStatus status;
  final double progress;

  SplashState copyWith({SplashStatus? status, double? progress}) {
    return SplashState(
      status: status ?? this.status,
      progress: progress ?? this.progress,
    );
  }

  @override
  List<Object?> get props => [status, progress];
}

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(const SplashState());

  Future<void> initialize() async {
    emit(const SplashState(status: SplashStatus.initializing, progress: 0.45));
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (isClosed) return;
    emit(const SplashState(status: SplashStatus.ready, progress: 1.0));
  }
}
