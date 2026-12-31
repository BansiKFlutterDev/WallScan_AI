import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../scan_result/domain/entities/wall_issue.dart';
import '../../../scan_result/domain/entities/wall_scan.dart';
import '../../../scan_result/domain/repositories/scan_repository.dart';

enum HistoryFilter {
  all,
  actionNeeded,
  cracks,
  spalling,
  corrosion,
  dampness,
  mold,
  clear,
}

abstract class ScanHistoryState extends Equatable {
  const ScanHistoryState();

  @override
  List<Object?> get props => [];
}

class ScanHistoryLoading extends ScanHistoryState {
  const ScanHistoryLoading();
}

class ScanHistoryLoaded extends ScanHistoryState {
  const ScanHistoryLoaded({
    required this.allScans,
    required this.filter,
    this.searchQuery = '',
    this.newestFirst = true,
  });

  final List<WallScan> allScans;
  final HistoryFilter filter;
  final String searchQuery;
  final bool newestFirst;

  List<WallScan> get filteredScans {
    Iterable<WallScan> list = allScans;

    switch (filter) {
      case HistoryFilter.all:
        break;
      case HistoryFilter.actionNeeded:
        list = list.where((s) => s.condition != ScanCondition.clear);
      case HistoryFilter.clear:
        list = list.where((s) => s.condition == ScanCondition.clear);
      case HistoryFilter.cracks:
        list = list.where(
          (s) => s.issues.any((i) => i.type == IssueType.crack),
        );
      case HistoryFilter.spalling:
        list = list.where(
          (s) => s.issues.any((i) => i.type == IssueType.peelingPaint),
        );
      case HistoryFilter.corrosion:
        list = list.where(
          (s) => s.issues.any((i) => i.type == IssueType.corrosion),
        );
      case HistoryFilter.dampness:
        list = list.where(
          (s) => s.issues.any((i) => i.type == IssueType.dampness),
        );
      case HistoryFilter.mold:
        list = list.where(
          (s) => s.issues.any((i) => i.type == IssueType.mold),
        );
    }

    if (searchQuery.trim().isNotEmpty) {
      final q = searchQuery.trim().toLowerCase();
      list = list.where(
        (s) =>
            s.roomName.toLowerCase().contains(q) ||
            s.wallLabel.toLowerCase().contains(q) ||
            s.summaryText.toLowerCase().contains(q) ||
            s.scanCode.toLowerCase().contains(q),
      );
    }

    final result = list.toList();
    if (!newestFirst) {
      return result.reversed.toList();
    }
    return result;
  }

  int get actionCount =>
      allScans.where((s) => s.condition != ScanCondition.clear).length;

  int get clearCount =>
      allScans.where((s) => s.condition == ScanCondition.clear).length;

  ScanHistoryLoaded copyWith({
    List<WallScan>? allScans,
    HistoryFilter? filter,
    String? searchQuery,
    bool? newestFirst,
  }) {
    return ScanHistoryLoaded(
      allScans: allScans ?? this.allScans,
      filter: filter ?? this.filter,
      searchQuery: searchQuery ?? this.searchQuery,
      newestFirst: newestFirst ?? this.newestFirst,
    );
  }

  @override
  List<Object?> get props => [allScans, filter, searchQuery, newestFirst];
}

class ScanHistoryError extends ScanHistoryState {
  const ScanHistoryError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class ScanHistoryCubit extends Cubit<ScanHistoryState> {
  ScanHistoryCubit({required this.scanRepository})
    : super(const ScanHistoryLoading());

  final ScanRepository scanRepository;
  StreamSubscription<List<WallScan>>? _subscription;

  void startWatching() {
    emit(const ScanHistoryLoading());
    _subscription?.cancel();
    _subscription = scanRepository.watchScanHistory().listen(
      (scans) {
        final current = state;
        if (current is ScanHistoryLoaded) {
          emit(current.copyWith(allScans: scans));
        } else {
          emit(ScanHistoryLoaded(allScans: scans, filter: HistoryFilter.all));
        }
      },
      onError: (Object e) {
        emit(ScanHistoryError('Failed to load scan history: $e'));
      },
    );
  }

  void setFilter(HistoryFilter filter) {
    final current = state;
    if (current is ScanHistoryLoaded) {
      emit(current.copyWith(filter: filter));
    }
  }

  void setSearchQuery(String query) {
    final current = state;
    if (current is ScanHistoryLoaded) {
      emit(current.copyWith(searchQuery: query));
    }
  }

  void toggleSortOrder() {
    final current = state;
    if (current is ScanHistoryLoaded) {
      emit(current.copyWith(newestFirst: !current.newestFirst));
    }
  }

  Future<void> deleteScan(String scanId) async {
    try {
      await scanRepository.deleteScan(scanId);
    } catch (e) {
      emit(ScanHistoryError('Unable to delete scan: $e'));
    }
  }

  Future<void> clearAllScans() async {
    try {
      await scanRepository.clearAllScans();
    } catch (e) {
      emit(ScanHistoryError('Unable to clear scan history: $e'));
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
