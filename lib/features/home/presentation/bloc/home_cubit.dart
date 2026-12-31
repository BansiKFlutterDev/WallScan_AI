import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../scan_result/domain/entities/wall_scan.dart';
import '../../../scan_result/domain/repositories/scan_repository.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  const HomeLoaded({
    required this.recentScans,
    required this.totalInspections,
    required this.activeAlerts,
    required this.totalIssues,
  });

  final List<WallScan> recentScans;
  final int totalInspections;
  final int activeAlerts;
  final int totalIssues;

  @override
  List<Object?> get props => [
    recentScans,
    totalInspections,
    activeAlerts,
    totalIssues,
  ];
}

class HomeError extends HomeState {
  const HomeError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required this.scanRepository}) : super(const HomeInitial());

  final ScanRepository scanRepository;
  StreamSubscription<List<WallScan>>? _subscription;

  void startWatching() {
    emit(const HomeLoading());
    _subscription?.cancel();
    _subscription = scanRepository.watchScanHistory().listen(
      (scans) {
        final activeCount = scans
            .where((s) => s.condition != ScanCondition.clear)
            .length;
        final totalIssuesCount = scans.fold<int>(
          0,
          (sum, s) => sum + s.issues.length,
        );
        emit(
          HomeLoaded(
            recentScans: scans.take(3).toList(),
            totalInspections: scans.length,
            activeAlerts: activeCount,
            totalIssues: totalIssuesCount,
          ),
        );
      },
      onError: (Object e) {
        emit(HomeError('Unable to load dashboard: $e'));
      },
    );
  }

  Future<void> refresh() async {
    try {
      final scans = await scanRepository.getScanHistory();
      if (isClosed) return;
      final activeCount = scans
          .where((s) => s.condition != ScanCondition.clear)
          .length;
      final totalIssuesCount = scans.fold<int>(
        0,
        (sum, s) => sum + s.issues.length,
      );
      emit(
        HomeLoaded(
          recentScans: scans.take(3).toList(),
          totalInspections: scans.length,
          activeAlerts: activeCount,
          totalIssues: totalIssuesCount,
        ),
      );
    } catch (e) {
      if (isClosed) return;
      emit(HomeError('Unable to load dashboard: $e'));
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
