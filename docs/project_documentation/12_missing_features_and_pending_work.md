# 12. Missing Features, Architectural Notes, and Pending Work — WallScan AI

This audit lists all genuine gaps, incomplete wiring, and pending verification items based strictly on the current source code:

## 1. AI & ML Gaps
1. **Dampness & Mold Classes Unavailable:** The bundled `YOLOv8n-OSRA INT8` model only detects `corrosion`, `crack`, and `Coating spalling`. Detecting dampness stains and mold spots requires training/converting a dedicated multi-class wall defect `.tflite` model.
2. **Segmentation Mask Rendering Not Yet Wired:** The model outputs `[1, 160, 160, 32]` mask prototypes alongside `[1, 39, 8500]` detections, but `YoloSurfaceProcessor` currently extracts bounding boxes only and does not compute/render pixel-level segmentation masks.
3. **Model License Clarification:** The source repository (`boobathi-phygit-01/Surface-Defects-Segmentation`) does not include an explicit `LICENSE` file. Before commercial App Store / Play Store release, verify licensing or swap in an explicitly MIT/Apache-2.0/custom-trained model.

## 2. Feature & Wiring Gaps
1. **Settings Preferences Not Consumed by Scanner/Results:** `SettingsCubit` persists `lidarAssist`, `highSensitivityDampness`, `autoAlignGrid`, and `useMetricUnits` in Isar, but `CameraScannerScreen` and `ScanResultsScreen` do not yet read those settings at runtime.
2. **Onboarding Always Shown on Launch:** `WallScanApp` sets `initialRoute: AppRoutes.splash`, which always routes to `/onboarding`. Adding a persisted `hasCompletedOnboarding` flag in `AppSettingsCollection` would let returning users jump straight to `/home`.
3. **In-App PDF Viewer:** `PdfReportService` saves the PDF locally and opens the OS share sheet (`Share.shareXFiles`), but there is no dedicated in-app PDF preview screen.
4. **Scanner Mode Chips (`Standard AI`, `Crack`, `Spalling`):** Mode selection is passed in `ScannerPreviewArgs`, but `LiteRtWallAnalysisService` currently runs all 3 classes regardless of the selected mode chip.
5. **Unused Legacy Fields/Widgets:** `WallScan.sampleVariant`, `WallScan.isSampleDemo`, and `lib/core/widgets/sample_demo_banner.dart` remain from Phase 1 and can be cleaned up in a future refactor.

## 3. Testing & Device Verification Pending
1. **Physical Device Field Testing:** Live camera capture, gallery selection, Airplane Mode scanning, inference latency, and PDF sharing have not yet been executed on the physical **OPPO F33 Pro 5G (Android 16)** or physical **iOS** hardware.
2. **Isar Integration Test:** `test/widget_test.dart` uses an in-memory `ScanRepository` mock for VM tests; an integration test on a real device/emulator verifying `IsarScanRepository` across app restarts is still pending.
