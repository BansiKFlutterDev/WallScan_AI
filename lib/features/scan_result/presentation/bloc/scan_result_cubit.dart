import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../report/data/services/pdf_report_service.dart';
import '../../domain/entities/wall_scan.dart';
import '../../domain/repositories/scan_repository.dart';

class ScanResultState extends Equatable {
  const ScanResultState({
    required this.scan,
    this.isSaving = false,
    this.isExportingPdf = false,
    this.feedbackMessage,
    this.errorMessage,
  });

  final WallScan scan;
  final bool isSaving;
  final bool isExportingPdf;
  final String? feedbackMessage;
  final String? errorMessage;

  ScanResultState copyWith({
    WallScan? scan,
    bool? isSaving,
    bool? isExportingPdf,
    String? feedbackMessage,
    String? errorMessage,
    bool clearMessages = false,
  }) {
    return ScanResultState(
      scan: scan ?? this.scan,
      isSaving: isSaving ?? this.isSaving,
      isExportingPdf: isExportingPdf ?? this.isExportingPdf,
      feedbackMessage: clearMessages
          ? null
          : (feedbackMessage ?? this.feedbackMessage),
      errorMessage: clearMessages ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    scan,
    isSaving,
    isExportingPdf,
    feedbackMessage,
    errorMessage,
  ];
}

class ScanResultCubit extends Cubit<ScanResultState> {
  ScanResultCubit({
    required WallScan initialScan,
    required this.scanRepository,
    PdfReportService? pdfReportService,
  }) : _pdfReportService = pdfReportService ?? const PdfReportService(),
       super(ScanResultState(scan: initialScan));

  final ScanRepository scanRepository;
  final PdfReportService _pdfReportService;

  Future<void> saveScan() async {
    emit(state.copyWith(isSaving: true, clearMessages: true));
    try {
      final saved = state.scan.copyWith(
        isSaved: true,
        createdAt: state.scan.createdAt ?? DateTime.now(),
      );
      await scanRepository.saveScan(saved);
      if (isClosed) return;
      emit(
        state.copyWith(
          scan: saved,
          isSaving: false,
          feedbackMessage: 'Inspection saved to history.',
        ),
      );
    } catch (e) {
      if (isClosed) return;
      emit(
        state.copyWith(
          isSaving: false,
          errorMessage: 'Failed to save scan: $e',
        ),
      );
    }
  }

  Future<void> toggleIssueResolved(String issueId) async {
    final updatedIssues = state.scan.issues.map((issue) {
      if (issue.id == issueId) {
        return issue.copyWith(isResolved: !issue.isResolved);
      }
      return issue;
    }).toList();

    final updatedScan = state.scan.copyWith(issues: updatedIssues);
    emit(state.copyWith(scan: updatedScan, clearMessages: true));

    if (updatedScan.isSaved) {
      try {
        await scanRepository.updateScan(updatedScan);
      } catch (_) {
        // Keep UI responsive; repository error handled on explicit save.
      }
    }
  }

  Future<void> exportAndSharePdf() async {
    emit(state.copyWith(isExportingPdf: true, clearMessages: true));
    try {
      await _pdfReportService.shareReport(state.scan);
      if (isClosed) return;
      emit(
        state.copyWith(
          isExportingPdf: false,
          feedbackMessage: 'PDF report generated and ready to share.',
        ),
      );
    } catch (e) {
      if (isClosed) return;
      emit(
        state.copyWith(
          isExportingPdf: false,
          errorMessage: 'Unable to export PDF report: $e',
        ),
      );
    }
  }

  void clearMessages() {
    emit(state.copyWith(clearMessages: true));
  }
}
