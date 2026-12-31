# 07. Business Logic, State Management, and Data Flow — WallScan AI

## 1. End-to-End Execution Trace (Actual Code References)

1. **Image Capture / Selection:**
   - User taps shutter on `CameraScannerScreen` or **Choose from Gallery** on `GallerySelectionScreen`.
   - Calls `ScannerCubit.pickImage(source)` (`lib/features/scanner/presentation/bloc/scanner_cubit.dart`).
   - `ImagePicker.pickImage()` returns `XFile?`. `LocalImageStorageService.persistImage(file.path)` copies it to `<app_docs>/wallscan_images/wall_<ts>.<ext>`.
   - Navigates to `AppRoutes.imagePreview` with `ScannerPreviewArgs(imagePath: persistedPath, ...)`.
2. **Preview & Location Labeling:**
   - On `ImagePreviewScreen`, user can tap `rotate_90_degrees_cw_rounded` (`ScannerCubit.rotatePreview()`) and edit `_wallLocation`.
   - Tapping **Analyze Wall** calls `Navigator.pushReplacementNamed(AppRoutes.aiAnalysis, arguments: args.copyWith(wallLocation: _wallLocation, rotationTurns: state.rotationTurns))`.
3. **On-Device AI Analysis:**
   - `AiAnalysisLoadingScreen` creates `AnalysisCubit()..runAnalysis(...)`.
   - `AnalysisCubit` calls `LiteRtWallAnalysisService.analyzeWallSurface(...)`.
   - `YoloSurfaceProcessor.preprocessWallImage()` runs in `Isolate.run(...)`.
   - `Interpreter.invoke()` runs on-device LiteRT INT8 inference.
   - `YoloSurfaceProcessor.parseYoloDetections()` runs in `Isolate.run(...)` and maps detections to normalized `[0..1]` boxes.
   - `AnalysisCubit` emits `AnalysisState(isComplete: true, result: wallScan)`.
   - User taps **View Diagnostic Results** → `Navigator.pushReplacementNamed(AppRoutes.scanResults, arguments: state.result)`.
4. **Save, Update & PDF Export:**
   - `ScanResultsScreen` creates `ScanResultCubit(initialScan: scan, scanRepository: IsarScanRepository())`.
   - Tapping **Save Scan** calls `ScanResultCubit.saveScan()` → `IsarScanRepository.saveScan(saved)` → `isar.wallScanCollections.put(model)`.
   - `HomeCubit` and `ScanHistoryCubit` (both subscribed to `watchScanHistory()`) automatically receive the updated `List<WallScan>`.
   - Tapping **Mark Resolved** on `ScanDetailsScreen` calls `ScanResultCubit.toggleIssueResolved(issueId)` → updates state and calls `IsarScanRepository.updateScan(updatedScan)` if `isSaved == true`.
   - Tapping **Export PDF Report** calls `ScanResultCubit.exportAndSharePdf()` → `PdfReportService.shareReport(state.scan)` → writes `report_<id>.pdf` and opens OS share sheet via `Share.shareXFiles()`.

---

## 2. BLoC / Cubit State Inventory

| Cubit | States (`Equatable`) | Repository / Service Dependencies |
| --- | --- | --- |
| `SplashCubit` | `SplashState(status, progress)` | None |
| `OnboardingCubit` | `OnboardingState(currentPage, steps)` | None |
| `HomeCubit` | `HomeInitial`, `HomeLoading`, `HomeLoaded`, `HomeError` | `ScanRepository` (`IsarScanRepository`) |
| `ScannerCubit` | `ScannerState(selectedMode, flashEnabled, gridEnabled, isCapturing, rotationTurns, errorMessage)` | `ImagePicker`, `LocalImageStorageService` |
| `AnalysisCubit` | `AnalysisState(progress, stageLabel, stage1..3, isComplete, result, errorMessage)` | `WallAnalysisService` (`LiteRtWallAnalysisService`) |
| `ScanResultCubit` | `ScanResultState(scan, isSaving, isExportingPdf, feedbackMessage, errorMessage)` | `ScanRepository`, `PdfReportService` |
| `ScanHistoryCubit` | `ScanHistoryLoading`, `ScanHistoryLoaded(allScans, filter, searchQuery, newestFirst)`, `ScanHistoryError` | `ScanRepository` (`IsarScanRepository`) |
| `SettingsCubit` | `SettingsState(lidarAssist, highSensitivityDampness, autoAlignGrid, useMetricUnits, isLoaded)` | `SettingsRepository` (`IsarSettingsRepository`) |
