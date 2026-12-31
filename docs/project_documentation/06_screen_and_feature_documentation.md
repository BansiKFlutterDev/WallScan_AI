# 06. Screen-by-Screen Feature Documentation — WallScan AI

All 12 routes defined in `lib/core/routes/app_routes.dart` are implemented as real Flutter screens matching the Stitch dark navy (`#0A192F` / `#06101F`) and electric teal (`#00E5CC` / `#06D6A0`) design system.

| # | Screen Name | Route | File Path | Cubit |
| --- | --- | --- | --- | --- |
| 1 | **Splash Screen** | `/` | `lib/features/splash/presentation/pages/splash_screen.dart` | `SplashCubit` |
| 2 | **Onboarding Screen** | `/onboarding` | `lib/features/onboarding/presentation/pages/onboarding_screen.dart` | `OnboardingCubit` |
| 3 | **Home Dashboard** | `/home` | `lib/features/home/presentation/pages/home_dashboard_screen.dart` | `HomeCubit` |
| 4 | **Camera Scanner** | `/camera-scanner` | `lib/features/scanner/presentation/pages/camera_scanner_screen.dart` | `ScannerCubit` |
| 5 | **Gallery Selection** | `/gallery-selection` | `lib/features/scanner/presentation/pages/gallery_selection_screen.dart` | `ScannerCubit` |
| 6 | **Image Preview** | `/image-preview` | `lib/features/scanner/presentation/pages/image_preview_screen.dart` | `ScannerCubit` |
| 7 | **AI Analysis Loading** | `/ai-analysis` | `lib/features/analysis/presentation/pages/ai_analysis_loading_screen.dart` | `AnalysisCubit` |
| 8 | **Scan Results** | `/scan-results` | `lib/features/scan_result/presentation/pages/scan_results_screen.dart` | `ScanResultCubit` |
| 9 | **Scan Details** | `/scan-details` | `lib/features/scan_result/presentation/pages/scan_details_screen.dart` | `ScanResultCubit` |
| 10 | **Scan History** | `/scan-history` | `lib/features/scan_history/presentation/pages/scan_history_screen.dart` | `ScanHistoryCubit` |
| 11 | **Settings** | `/settings` | `lib/features/settings/presentation/pages/settings_screen.dart` | `SettingsCubit` |
| 12 | **About & Privacy** | `/about-privacy` | `lib/features/settings/presentation/pages/about_privacy_screen.dart` | None (stateless) |

---

### 1. Splash Screen
- **Purpose:** Branded launch screen with animated radar rings and engine status bar.
- **UI & Logic:** `SplashCubit.initialize()` updates progress (`0.45` → `1.0`). Tapping **Initialize Studio** navigates to `/onboarding`.

### 2. Onboarding Screen
- **Purpose:** Introduces WallScan AI's visible-surface inspection scope and offline-first privacy across 3 swipeable `PageView` pages.
- **Interactions:** Swipe pages, tap **Skip**, or tap **Continue** / **Get Started** → `/home`.

### 3. Home Dashboard
- **Purpose:** Central hub showing live inspection statistics and recent scans from Isar.
- **UI & Logic:** `HomeCubit.startWatching()` subscribes to `IsarScanRepository.watchScanHistory()`. Displays **Saved Scans** count, **Alerts** count, **Scan Wall Now** CTA, 3 quick shortcuts (`Cracks`, `Spalling`, `Gallery`), recent inspection cards (or empty state), and `FloatingBottomNav`.

### 4. Camera Scanner
- **Purpose:** Captures a wall photo via the device camera.
- **UI & Logic:** Blueprint grid backdrop, calibration frame with corner brackets, grid toggle, flash state toggle (UI state), mode selector (`Standard AI`, `Crack`, `Spalling`), gallery shortcut, and shutter button calling `ScannerCubit.pickImage(ImageSource.camera)`. On success, navigates to `/image-preview`.

### 5. Gallery Image Selection
- **Purpose:** Imports an existing wall photo from the device gallery and discloses supported vs. unsupported model classes.
- **UI & Logic:** **Choose from Gallery** calls `ScannerCubit.pickImage(ImageSource.gallery)` → `/image-preview`.

### 6. Image Preview
- **Purpose:** Lets the user review the captured/selected image, rotate it 90° (`rotatePreview()`), edit the room/wall location label via a modal bottom sheet, **Retake**, or proceed to **Analyze Wall** (`/ai-analysis`).

### 7. AI Analysis Loading
- **Purpose:** Runs real on-device `LiteRtWallAnalysisService` inference with an animated laser sweep and genuine progress stages (`15%` → `40%` → `70%` → `90%` → `100%`).
- **Error Handling:** Displays error card with **Retry On-Device Analysis** button if model loading or inference fails.

### 8. Scan Results
- **Purpose:** Displays the analyzed wall image with real bounding-box overlays (`_RealDetectionBoxesPainter`) and interactive marker pills, preliminary assessment score ring, safety disclaimer, and detected issue cards (or honest **No Visible Defects Detected** card).
- **Actions:** **Save Scan** (writes to Isar), **Export PDF Report** (generates & shares PDF), tap marker/card → `/scan-details`.

### 9. Scan Details
- **Purpose:** Detailed breakdown of a single `WallIssue`: zoomed image with bounding box, 2×2 telemetry grid (`AI Confidence`, `Substrate Layer`, `Orientation`, `Action Window`), `Probable Cause`, `Recommended Repair` steps, **Mark Resolved** toggle (persisted to Isar if scan is saved), and **Export PDF**.

### 10. Scan History
- **Purpose:** Lists all Isar-saved inspections with real-time `.watch()` updates.
- **Features:** Search bar (room, wall, summary, scan code), filter chips (`All`, `Action`, `Cracks`, `Spalling`, `Corrosion`, `No Detection`), newest/oldest sort toggle, single-scan delete with confirmation, and **Delete All** with confirmation.

### 11. Settings
- **Purpose:** Persisted local preferences (`SettingsCubit` + `SettingsRepository` in Isar): `LiDAR Depth Assist`, `High-Sensitivity Dampness`, `Auto-Align Architectural Grid`, `Measurement Units` (`Metric`/`Imperial`), `PDF Template` notice, **Clear Scan History** with confirmation, **About & Privacy** link, and **Replay Onboarding**.

### 12. About & Privacy
- **Purpose:** Static informational screen detailing app version (`1.0.0`), bundled model specs (`YOLOv8n-OSRA INT8`), supported vs. unsupported classes, camera AI limitations, and 100% offline local privacy.
