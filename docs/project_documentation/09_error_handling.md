# 09. Error Handling and Edge Cases Audit — WallScan AI

This table documents how every critical edge case is handled in the actual codebase, distinguishing between **Handled** and **Partially Handled / Gaps**:

| Edge Case | Status | Actual Implementation Details |
| --- | --- | --- |
| **Camera / Gallery Permission Denied** | **Handled** | `ScannerCubit.pickImage()` catches `PlatformException`, checks for `access_denied` / `permission` codes, and emits a user-friendly message shown via `SnackBar` on `CameraScannerScreen` and `GallerySelectionScreen`. |
| **User Cancels Camera / Gallery** | **Handled** | `pickImage()` returns `null`, resets `isCapturing = false`, and stays on the current screen without crashing. |
| **Invalid / Unsupported Image** | **Handled** | `YoloSurfaceProcessor.preprocessWallImage()` throws `FormatException('Unable to decode selected wall image.')` if `img.decodeImage()` returns `null`; caught by `AnalysisCubit` and shown with a Retry button. |
| **Large Camera Image (Memory)** | **Handled** | `preprocessWallImage()` downscales any image with width or height `> 1600px` before letterboxing to `640×640`, running inside `Isolate.run()`. |
| **Image Rotation** | **Handled** | `img.bakeOrientation()` normalizes EXIF rotation, and user rotation (`rotationTurns * 90°`) is applied during preprocessing. |
| **AI Model Loading / Inference Failure** | **Handled** | `AnalysisCubit.runAnalysis()` catches exceptions from `LiteRtWallAnalysisService` and emits `errorMessage`, rendering a Retry card on `AiAnalysisLoadingScreen`. |
| **No Detection / Low Confidence** | **Handled** | Detections `< 0.28` are filtered out. If 0 remain, `ScanResultsScreen` shows **No Visible Defects Detected** and explicitly states this does not certify wall safety. |
| **Database Failure** | **Handled** | `HomeCubit`, `ScanHistoryCubit`, `ScanResultCubit` wrap Isar operations in `try/catch` or stream `onError` and emit error states; `SettingsCubit` falls back to defaults. |
| **Missing / Deleted Image File** | **Handled** | `WallImageView` checks `File.existsSync()` and shows `_MissingImageFallback`; `PdfReportService` checks `await file.exists()` before embedding images. |
| **PDF Generation / Share Failure** | **Handled** | `ScanResultCubit.exportAndSharePdf()` catches exceptions and displays an error `SnackBar`. |
| **App Restart Persistence** | **Handled** | Images are copied to `getApplicationDocumentsDirectory()/wallscan_images/`, and scans/settings are stored in Isar (`wallscan_ai_db`). |
| **Empty Scan History** | **Handled** | `HomeDashboardScreen` and `ScanHistoryScreen` display dedicated empty-state cards with a **Start New Scan** CTA. |
| **Storage Full / Disk Write Error** | **Partial** | Exceptions are caught by `ScannerCubit` / `ScanResultCubit` / `PdfReportService`, though no dedicated "low disk space" pre-check exists. |
| **PDF Direct Open (View In-App)** | **Gap** | `PdfReportService` generates, saves locally, and opens the native OS share sheet (`Share.shareXFiles`), but there is no in-app PDF viewer screen. |
