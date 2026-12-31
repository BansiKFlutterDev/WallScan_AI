import '../../../scan_result/domain/entities/wall_scan.dart';

typedef AnalysisProgressCallback = void Function(
  double progress,
  String stageLabel,
);

/// Domain contract for on-device visible wall surface analysis.
/// Real or future AI models implement this interface without changing UI/BLoCs.
abstract class WallAnalysisService {
  Future<WallScan> analyzeWallSurface({
    required String imagePath,
    required String wallLocation,
    required String scanMode,
    int rotationTurns = 0,
    String languageCode = 'en',
    AnalysisProgressCallback? onProgress,
  });

  void dispose();
}
