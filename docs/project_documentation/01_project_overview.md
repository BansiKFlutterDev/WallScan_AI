# 01. Project Overview — WallScan AI

## 1. What is WallScan AI?

**WallScan AI** is an offline-first Flutter mobile application (targeting Android and iOS) designed for **visible wall surface inspection**. It allows users to capture a photo of an interior or exterior wall using their phone camera or select an existing photo from their gallery, run on-device AI surface defect detection using **LiteRT** (`flutter_litert`), review detected areas overlaid directly on the wall image, save inspection records locally in an **Isar** database, and generate/share structured **PDF inspection reports**.

---

## 2. What Problem Does It Solve?

Homeowners, property inspectors, landlords, painters, and maintenance teams often need a fast, structured way to document visible wall surface issues (such as hairline cracks, peeling paint/coating spalling, and surface corrosion/staining) without:
- Relying on cloud-based AI services that require paid API keys, internet connectivity, or uploading private home photos to external servers.
- Manually organizing scattered phone photos without bounding-box annotations, timestamps, room labels, or formatted PDF summaries.

---

## 3. Main Purpose

The core purpose of WallScan AI is to provide a **private, offline-capable, mobile-first visual inspection tool** that:
1. Captures or imports wall surface photographs.
2. Runs a bundled, quantized on-device neural network (`YOLOv8n-OSRA INT8`) to locate visible surface defects.
3. Persists inspection history and images locally on the device.
4. Exports clear, shareable PDF reports containing original and annotated images alongside honest inspection disclaimers.

---

## 4. Target Users

- **Homeowners & Tenants:** Documenting move-in/move-out wall conditions or tracking visible cracks and peeling paint over time.
- **Property & Building Inspectors:** Conducting preliminary visual walkthroughs in basements, stairwells, or new sites without reliable internet.
- **Painting & Renovation Contractors:** Logging surface spalling/peeling before quoting prep work and repainting.
- **Facility & Maintenance Teams:** Tracking visible surface wear across rooms and exporting PDF summaries.

---

## 5. Primary Use Cases

1. **On-Site Wall Capture & Offline Scan:** Take a photo in Airplane Mode or poor signal, label the room/wall, and run on-device AI inference.
2. **Gallery Photo Inspection:** Import an existing wall photo from the device gallery and inspect it for visible defects.
3. **Inspection Archival & Search:** Save inspections locally, search by room/wall/defect, filter by defect category, and sort by date.
4. **Issue Tracking:** Open individual detected areas, review recommendations, and toggle a defect's `Resolved` status.
5. **PDF Reporting:** Generate a local A4 PDF report with original and bounding-box overlay images and share it via email, WhatsApp, or local file apps.

---

## 6. Complete User Journey

```text
App Launch (SplashScreen)
  → Onboarding (OnboardingScreen — 3 swipeable steps or Skip)
  → Home Dashboard (HomeDashboardScreen — live saved scan count, recent scans)
  → Camera Scanner (CameraScannerScreen) OR Gallery Selection (GallerySelectionScreen)
  → Image Preview (ImagePreviewScreen — rotate 90°, edit room/wall location label)
  → On-Device AI Analysis (AiAnalysisLoadingScreen — preprocess, LiteRT inference, NMS)
  → Scan Results (ScanResultsScreen — bounding boxes, score, detected issues, Save Scan, Export PDF)
  → Scan Details (ScanDetailsScreen — zoomed box, telemetry, probable cause, repair steps, Mark Resolved)
  → Scan History (ScanHistoryScreen — search, filter by defect type, sort, delete single/all)
  → Settings & About/Privacy (SettingsScreen → AboutPrivacyScreen)
```

---

## 7. Main Modules (Feature-First)

| Module | Directory | Responsibility |
| --- | --- | --- |
| **Core** | `lib/core/` | Centralized dark navy & teal `ThemeData`, spacing/radii tokens, named routing, Isar singleton, local image storage, and reusable UI widgets. |
| **Splash** | `lib/features/splash/` | Animated brand launch screen and initialization state (`SplashCubit`). |
| **Onboarding** | `lib/features/onboarding/` | 3-step product & safety introduction (`OnboardingCubit`). |
| **Home** | `lib/features/home/` | Live dashboard watching Isar scan history, stats, quick shortcuts, and recent scans (`HomeCubit`). |
| **Scanner** | `lib/features/scanner/` | Camera & gallery capture (`image_picker`), persistent image copying (`path_provider`), rotation, and wall location labeling (`ScannerCubit`). |
| **Analysis** | `lib/features/analysis/` | Pure-Dart image preprocessing & YOLOv8-seg INT8 parsing (`YoloSurfaceProcessor`) + `flutter_litert` inference (`LiteRtWallAnalysisService`, `AnalysisCubit`). |
| **Scan Result** | `lib/features/scan_result/` | Domain entities (`WallScan`, `WallIssue`), Isar models/repository, results & issue detail screens (`ScanResultCubit`). |
| **Scan History** | `lib/features/scan_history/` | Reactive history list with search, defect-type filters, date sort, and delete/clear-all (`ScanHistoryCubit`). |
| **Report** | `lib/features/report/` | A4 PDF generation with original + annotated overlay images and system sharing (`PdfReportService`). |
| **Settings** | `lib/features/settings/` | Persisted Isar preferences, clear history action, and `AboutPrivacyScreen` (`SettingsCubit`). |

---

## 8. Current Project Limitations (Honest Audit)

1. **Supported Defect Classes Only:** The bundled `YOLOv8n-OSRA INT8` model (`assets/models/surface_defects_yolov8n_int8.tflite`) is trained on 3 classes: `crack`, `Coating spalling`, and `corrosion`. It **does not** detect dampness-like stains or mold/fungus spots.
2. **Bounding Boxes vs. Pixel Masks:** While the model outputs both detection boxes (`[1, 39, 8500]`) and mask prototypes (`[1, 160, 160, 32]`), the current `YoloSurfaceProcessor` parses and maps bounding boxes (`bboxLeft/Top/Right/Bottom`) and does **not** yet render pixel-level segmentation masks.
3. **No Hidden Inspection or Physical Measurements:** Camera RGB images cannot inspect inside walls, detect internal pipes or electrical wiring, measure crack depth, measure physical area in $m^2$ without a calibration target, or certify structural safety.
4. **Settings Toggles Not Wired to Inference/Camera:** `SettingsCubit` persists `lidarAssist`, `highSensitivityDampness`, `autoAlignGrid`, and `useMetricUnits` in Isar, but `CameraScannerScreen` uses its own `ScannerCubit.gridEnabled` default (`true`) and `LiteRtWallAnalysisService` does not yet read `SettingsState`.
5. **Physical Device Testing Pending:** Static analysis (`flutter analyze`), unit/widget tests (`flutter test`), and Android debug APK compilation (`flutter build apk --debug`) have passed; live on-device camera, gallery, and LiteRT inference testing on the target OPPO F33 Pro 5G (Android 16) and iOS hardware has not yet been executed in this environment.
