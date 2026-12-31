# 02. Technology Stack — WallScan AI

## 1. Environment & SDK Versions

| Component | Verified Version |
| --- | --- |
| **Flutter SDK** | `3.47.0-0.4.pre` (`beta` channel) |
| **Dart SDK** | `3.13.0` (`build 3.13.0-282.4.beta`, pubspec constraint `^3.13.0-282.4.beta`) |
| **Android Gradle Plugin (AGP)** | `9.1.0` (`android/settings.gradle.kts`) |
| **Kotlin Gradle Plugin** | `2.4.0` (`android/settings.gradle.kts`) |
| **Java Compatibility** | Java 17 (`android/app/build.gradle.kts`) |

---

## 2. Installed Packages & Actual Usage

Every package listed below is present in `pubspec.yaml` and verified in actual Dart source files:

| Technology / Package | `pubspec.yaml` Constraint | Purpose | Where It Is Used | Why It Is Needed |
| --- | --- | --- | --- | --- |
| `flutter_bloc` | `^9.1.1` | State management (`Cubit`, `BlocProvider`, `BlocBuilder`, `BlocConsumer`) | All features (`SplashCubit`, `OnboardingCubit`, `HomeCubit`, `ScannerCubit`, `AnalysisCubit`, `ScanResultCubit`, `ScanHistoryCubit`, `SettingsCubit`) | Separates business logic and async state transitions from UI widgets. |
| `equatable` | `^2.0.7` | Value-based equality for states & domain entities | All Cubit states, `WallScan`, `WallIssue`, `OnboardingStepData`, `ScannerPreviewArgs` | Prevents redundant widget rebuilds and simplifies BLoC testing. |
| `flutter_litert` | `^4.5.0` | On-device LiteRT (TFLite) model execution | `lib/features/analysis/data/services/litert_wall_analysis_service.dart` | Runs `surface_defects_yolov8n_int8.tflite` offline on CPU without external APIs. |
| `image` | `^4.5.4` | Pure-Dart image decoding, EXIF orientation, rotation, resizing, JPEG encoding, and bounding-box drawing | `yolo_surface_processor.dart` (Isolate preprocessing) & `pdf_report_service.dart` (overlay image rendering) | Prepares `640×640` INT8 input tensors in background isolates and renders annotated images for PDFs. |
| `isar_community` | `^3.3.0` | Local NoSQL database (schema annotations, queries, reactive `.watch()` streams) | `isar_service.dart`, `wall_scan_collection.dart`, `app_settings_collection.dart`, `isar_scan_repository.dart`, `isar_settings_repository.dart` | Persists scan history, bounding boxes, issue states, and app settings offline across restarts. |
| `isar_community_flutter_libs` | `^3.3.0` | Native Isar binaries for Android/iOS (AGP 8+/9+ namespace compatible) | Linked automatically at native build time | Provides the compiled native Isar engine on mobile devices. |
| `path_provider` | `^2.1.5` | Resolves app-private documents directory (`getApplicationDocumentsDirectory()`) | `isar_service.dart`, `local_image_storage_service.dart`, `pdf_report_service.dart` | Stores Isar DB files, copied wall images, and generated PDFs safely across restarts. |
| `image_picker` | `^1.1.2` | Native camera capture and gallery photo selection | `lib/features/scanner/presentation/bloc/scanner_cubit.dart` | Captures wall photos (`ImageSource.camera`) or picks from gallery (`ImageSource.gallery`). |
| `google_fonts` | `^6.2.1` | Typography (`Red Hat Text`, `Instrument Sans`, `Source Code Pro`) | `lib/core/theme/app_theme.dart` | Matches the Stitch design system typography with tabular figures for metrics. |
| `pdf` | `^3.11.1` | Client-side A4 PDF document generation | `lib/features/report/data/services/pdf_report_service.dart` | Builds multi-page inspection reports with original & overlay images. |
| `share_plus` | `^10.1.4` | Native OS share sheet (`Share.shareXFiles`) | `lib/features/report/data/services/pdf_report_service.dart` | Allows users to share saved local PDF reports via any installed app. |
| `cupertino_icons` | `^1.0.8` | iOS-style icon font | Bundled in `pubspec.yaml` | Standard Flutter iOS icon support. |

### Dev Dependencies

| Package | Constraint | Purpose |
| --- | --- | --- |
| `isar_community_generator` | `^3.3.0` | Generates `*.g.dart` Isar schema adapters (`wall_scan_collection.g.dart`, `app_settings_collection.g.dart`). |
| `build_runner` | `^2.4.15` | Executes Dart code generation (`dart run build_runner build --delete-conflicting-outputs`). |
| `flutter_lints` | `^6.0.0` | Enforces Effective Dart static analysis rules via `analysis_options.yaml`. |
| `flutter_test` | SDK | Runs unit and widget tests (`test/widget_test.dart`). |

---

## 3. Architecture & Technical Choices Not Used (By Design)

- **No Dependency Injection Container (e.g. `get_it`):** Repositories and services are instantiated directly in `BlocProvider` factories and Cubit constructors (with optional constructor injection for unit testing).
- **No `camera` live preview plugin:** Camera capture uses `image_picker` (`ImageSource.camera`), which delegates to the device's native camera app rather than embedding a custom `CameraController` live feed.
- **No Firebase, No Auth, No External AI APIs:** Strictly offline-first as required for the MVP.
