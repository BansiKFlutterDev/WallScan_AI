# 03. Project Architecture & Startup Flow — WallScan AI

## 1. Architectural Pattern

WallScan AI uses **Clean Architecture** with a **feature-first folder structure** and **BLoC (Cubit) + Equatable** for state management:

- **Presentation Layer (`presentation/`):** Flutter `StatelessWidget` / `StatefulWidget` screens, custom painters, and `Cubit` classes managing UI states (`Loading`, `Loaded`, `Error`, etc.). Widgets contain no database, file-system, or ML logic.
- **Domain Layer (`domain/`):** Pure Dart entities (`WallScan`, `WallIssue`), abstract repository contracts (`ScanRepository`), and service abstractions (`WallAnalysisService`). Note: The project uses direct repository/service calls from Cubits rather than separate single-method `UseCase` wrapper classes.
- **Data Layer (`data/`):** Concrete implementations (`IsarScanRepository`, `SettingsRepository`, `LiteRtWallAnalysisService`, `PdfReportService`), Isar `@collection` / `@embedded` models (`WallScanCollection`, `AppSettingsCollection`), and pure-Dart ML processors (`YoloSurfaceProcessor`).

---

## 2. Application Startup Execution Flow

1. **Entry Point (`lib/main.dart`):**
   - `main()` calls `WidgetsFlutterBinding.ensureInitialized()` so platform channels (`path_provider`, `image_picker`, `flutter_litert`) are ready before `runApp(const WallScanApp())`.
   - **Note on Lazy Initialization:** Isar (`IsarService.instance.db`) and the LiteRT interpreter (`LiteRtWallAnalysisService._ensureInterpreter()`) are initialized **lazily** on first use rather than blocking `main()` at startup.
2. **Root Widget (`WallScanApp` in `lib/main.dart`):**
   - Configures `MaterialApp` with:
     - `theme: AppTheme.lightTheme` (`lib/core/theme/app_theme.dart`)
     - `initialRoute: AppRoutes.splash` (`'/'`)
     - `onGenerateRoute` mapping all 12 routes via `buildAppRoute()` (240ms `FadeTransition`).
3. **Splash Screen (`lib/features/splash/presentation/pages/splash_screen.dart`):**
   - Wraps itself in `BlocProvider(create: (_) => SplashCubit()..initialize())`.
   - `SplashCubit.initialize()` emits `progress: 0.45`, waits 500ms, then emits `SplashStatus.ready` (`progress: 1.0`).
   - User taps **Initialize Studio** → `Navigator.pushReplacementNamed(AppRoutes.onboarding)`.
4. **Onboarding (`lib/features/onboarding/presentation/pages/onboarding_screen.dart`):**
   - Displays 3 swipeable `OnboardingStepData` pages via `OnboardingCubit`.
   - Tapping **Skip** or **Get Started** navigates to `AppRoutes.home` (`HomeDashboardScreen`).
   - *Note:* Onboarding is always shown on app launch (there is no persisted `hasCompletedOnboarding` flag yet).
5. **Home Dashboard (`lib/features/home/presentation/pages/home_dashboard_screen.dart`):**
   - Creates `HomeCubit(scanRepository: IsarScanRepository())..startWatching()`.
   - `IsarService.instance.db` opens `wallscan_ai_db` in `getApplicationDocumentsDirectory()`, and `watchScanHistory()` emits live updates whenever scans are saved or deleted.

---

## 3. Complete Folder Structure

```text
wallscan_ai/
├── .agent/rules/wallscan_ai_rules.md     # Permanent project rules
├── AGENTS.md                             # AI agent summary instructions
├── README.md                             # Project overview & status
├── pubspec.yaml                          # Dependencies & model asset declaration
├── assets/
│   └── models/
│       └── surface_defects_yolov8n_int8.tflite  # Bundled YOLOv8n-OSRA INT8 model (5.56 MB)
├── android/
│   ├── gradle.properties                 # Includes kotlin.incremental=false for Windows builds
│   └── app/src/main/AndroidManifest.xml  # CAMERA permission
├── ios/Runner/Info.plist                 # NSCameraUsageDescription & NSPhotoLibraryUsageDescription
├── lib/
│   ├── main.dart                         # App entry point & route table
│   ├── core/
│   │   ├── constants/app_constants.dart  # App name, version, safety disclaimers
│   │   ├── routes/app_routes.dart        # 12 named route constants & FadeTransition builder
│   │   ├── services/
│   │   │   ├── isar_service.dart         # Lazy Isar singleton
│   │   │   └── local_image_storage_service.dart # Copies/deletes wall images in app docs
│   │   ├── theme/
│   │   │   ├── app_colors.dart           # Stitch color palette tokens
│   │   │   ├── app_spacing.dart          # 4px-grid spacing & border radii tokens
│   │   │   └── app_theme.dart            # Centralized ThemeData & tabular mono styles
│   │   └── widgets/
│   │       ├── blueprint_grid_painter.dart # BlueprintGridPainter & WallImageView
│   │       ├── floating_bottom_nav.dart  # Midnight navy pill bottom navigation bar
│   │       ├── sample_demo_banner.dart   # Reusable info banner widget (unused in prod screens)
│   │       └── turquoise_cta_button.dart # TurquoiseCtaButton & NavyPrimaryButton
│   └── features/
│       ├── splash/
│       │   └── presentation/{bloc/splash_cubit.dart, pages/splash_screen.dart}
│       ├── onboarding/
│       │   └── presentation/{bloc/onboarding_cubit.dart, pages/onboarding_screen.dart}
│       ├── home/
│       │   └── presentation/{bloc/home_cubit.dart, pages/home_dashboard_screen.dart}
│       ├── scanner/
│       │   └── presentation/
│       │       ├── bloc/scanner_cubit.dart
│       │       └── pages/{camera_scanner_screen.dart, gallery_selection_screen.dart, image_preview_screen.dart}
│       ├── analysis/
│       │   ├── domain/services/wall_analysis_service.dart
│       │   ├── data/
│       │   │   ├── processors/yolo_surface_processor.dart
│       │   │   └── services/litert_wall_analysis_service.dart
│       │   └── presentation/{bloc/analysis_cubit.dart, pages/ai_analysis_loading_screen.dart}
│       ├── scan_result/
│       │   ├── domain/{entities/{wall_scan.dart, wall_issue.dart}, repositories/scan_repository.dart}
│       │   ├── data/{models/{wall_scan_collection.dart, wall_scan_collection.g.dart}, repositories/isar_scan_repository.dart}
│       │   └── presentation/{bloc/scan_result_cubit.dart, pages/{scan_results_screen.dart, scan_details_screen.dart}}
│       ├── scan_history/
│       │   └── presentation/{bloc/scan_history_cubit.dart, pages/scan_history_screen.dart}
│       ├── report/
│       │   └── data/services/pdf_report_service.dart
│       └── settings/
│           ├── data/{models/{app_settings_collection.dart, app_settings_collection.g.dart}, repositories/isar_settings_repository.dart}
│           └── presentation/{bloc/settings_cubit.dart, pages/{settings_screen.dart, about_privacy_screen.dart}}
└── test/
    └── widget_test.dart                  # Preprocessing, YOLO parsing, Cubit & Splash tests
```

---

## 4. Layer Communication

```text
UI Widget (StatelessWidget / StatefulWidget)
  │ dispatches method calls (e.g., cubit.saveScan(), cubit.runAnalysis())
  ▼
BLoC / Cubit (manages Equatable states, subscriptions, loading/error states)
  │ calls abstract contracts / services
  ▼
Domain Contracts (ScanRepository, WallAnalysisService)
  │ implemented by
  ▼
Data Layer (IsarScanRepository, LiteRtWallAnalysisService, PdfReportService, LocalImageStorageService)
  │ interacts with
  ▼
Device Resources (Isar DB, App Documents Directory, LiteRT C++ Runtime via FFI, ImagePicker)
```
