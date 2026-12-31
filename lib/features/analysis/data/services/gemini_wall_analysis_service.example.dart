import '../../domain/exceptions/analysis_exceptions.dart';
import '../../domain/services/wall_analysis_service.dart';
import '../../../scan_result/domain/entities/wall_scan.dart';

/// Placeholder stub committed to GitHub.
/// The real `gemini_wall_analysis_service.dart` is excluded via `.gitignore`.
class GeminiWallAnalysisService implements WallAnalysisService {
  @override
  Future<WallScan> analyzeWallSurface({
    required String imagePath,
    required String wallLocation,
    required String scanMode,
    int rotationTurns = 0,
    String languageCode = 'en',
    AnalysisProgressCallback? onProgress,
  }) async {
    throw const AnalysisServiceException(
      'Private analysis service is not included in this repository.',
    );
  }

  @override
  void dispose() {}
}
