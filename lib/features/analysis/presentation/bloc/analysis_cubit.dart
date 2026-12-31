import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/device_scan_limit_service.dart';
import '../../../scan_result/domain/entities/wall_scan.dart';
import '../../data/services/gemini_wall_analysis_service.dart';
import '../../domain/exceptions/analysis_exceptions.dart';
import '../../domain/services/wall_analysis_service.dart';

enum AnalysisStageStatus { done, active, queued }

class AnalysisState extends Equatable {
  const AnalysisState({
    this.progress = 0.0,
    this.stageLabel = 'Preparing AI wall analysis…',
    this.stage1 = AnalysisStageStatus.active,
    this.stage2 = AnalysisStageStatus.queued,
    this.stage3 = AnalysisStageStatus.queued,
    this.isComplete = false,
    this.isLimitReached = false,
    this.isNoInternet = false,
    this.result,
    this.errorMessage,
  });

  final double progress;
  final String stageLabel;
  final AnalysisStageStatus stage1;
  final AnalysisStageStatus stage2;
  final AnalysisStageStatus stage3;
  final bool isComplete;
  final bool isLimitReached;
  final bool isNoInternet;
  final WallScan? result;
  final String? errorMessage;

  int get percentage => (progress * 100).round();

  String get passLabel {
    if (isComplete) return 'ANALYSIS · COMPLETE';
    if (stage3 == AnalysisStageStatus.active) return 'PASS 3/3 · ASSESSMENT';
    if (stage2 == AnalysisStageStatus.active) return 'PASS 2/3 · DETECTION';
    return 'PASS 1/3 · PREPARATION';
  }

  @override
  List<Object?> get props => [
    progress,
    stageLabel,
    stage1,
    stage2,
    stage3,
    isComplete,
    isLimitReached,
    isNoInternet,
    result,
    errorMessage,
  ];
}

class AnalysisCubit extends Cubit<AnalysisState> {
  AnalysisCubit({
    WallAnalysisService? analysisService,
    DeviceScanLimitService? scanLimitService,
  }) : _analysisService = analysisService ?? GeminiWallAnalysisService(),
       _scanLimitService = scanLimitService ?? DeviceScanLimitService(),
       super(const AnalysisState());

  final WallAnalysisService _analysisService;
  final DeviceScanLimitService _scanLimitService;

  Future<void> runAnalysis({
    required String? imagePath,
    required String wallLocation,
    required String scanMode,
    int rotationTurns = 0,
    String languageCode = 'en',
  }) async {
    if (imagePath == null || imagePath.isEmpty) {
      emit(
        const AnalysisState(
          errorMessage:
              'No wall image selected. Please capture or pick a photo.',
        ),
      );
      return;
    }

    try {
      final canScan = await _scanLimitService.canScan();
      if (!canScan) {
        if (isClosed) return;
        emit(
          const AnalysisState(
            isLimitReached: true,
            errorMessage: 'Scan limit reached for this device.',
          ),
        );
        return;
      }

      final result = await _analysisService.analyzeWallSurface(
        imagePath: imagePath,
        wallLocation: wallLocation,
        scanMode: scanMode,
        rotationTurns: rotationTurns,
        languageCode: languageCode,
        onProgress: (progress, label) {
          if (isClosed) return;
      await _scanLimitService.recordCompletedScan();
      if (isClosed) return;
          emit(
            AnalysisState(
              progress: progress,
              stageLabel: label,
              stage1: progress >= 0.40
                  ? AnalysisStageStatus.done
                  : AnalysisStageStatus.active,
              stage2: progress >= 0.90
                  ? AnalysisStageStatus.done
                  : (progress >= 0.40
                        ? AnalysisStageStatus.active
                        : AnalysisStageStatus.queued),
              stage3: progress >= 1.0
                  ? AnalysisStageStatus.done
                  : (progress >= 0.90
                        ? AnalysisStageStatus.active
                        : AnalysisStageStatus.queued),
            ),
          );
        },
      );
      if (isClosed) return;
      await _scanLimitService.recordCompletedScan();
      if (isClosed) return;

      emit(
        AnalysisState(
          progress: 1.0,
          stageLabel: 'Wall analysis complete',
          stage1: AnalysisStageStatus.done,
          stage2: AnalysisStageStatus.done,
          stage3: AnalysisStageStatus.done,
          isComplete: true,
          result: result,
        ),
      );
    } on AnalysisLimitReachedException catch (e) {
      if (isClosed) return;
      await _scanLimitService.recordCompletedScan();
      if (isClosed) return;
      emit(
        AnalysisState(
          isLimitReached: true,
          errorMessage: e.message,
        ),
      );
    } on AnalysisNoInternetException catch (e) {
      if (isClosed) return;
      await _scanLimitService.recordCompletedScan();
      if (isClosed) return;
      emit(
        AnalysisState(
          isNoInternet: true,
          errorMessage: e.message,
        ),
      );
    } on AnalysisApiKeyMissingException catch (e) {
      if (isClosed) return;
      await _scanLimitService.recordCompletedScan();
      if (isClosed) return;
      emit(AnalysisState(errorMessage: e.message));
    } on AnalysisServiceException catch (e) {
      if (isClosed) return;
      await _scanLimitService.recordCompletedScan();
      if (isClosed) return;
      emit(AnalysisState(errorMessage: e.message));
    } catch (_) {
      if (isClosed) return;
      await _scanLimitService.recordCompletedScan();
      if (isClosed) return;
      emit(
        const AnalysisState(
          errorMessage:
              'AI wall analysis could not be completed. Please try again.',
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    _analysisService.dispose();
    return super.close();
  }
}
