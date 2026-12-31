# WallScan AI

AI-powered **visible** wall surface inspection mobile application built with **Flutter & Dart** for **Android and iOS**.

> **Portfolio Showcase Repository:** This public repository showcases the app's **UI, Clean Architecture, BLoC state management, local Isar database, and PDF reporting**. Sensitive API keys, scan-limit configuration, and the main AI API service implementation are intentionally excluded via `.gitignore` (see template files below).

---

## Project Overview

WallScan AI helps users capture photos of interior or exterior wall surfaces, analyze visible surface conditions, view normalized bounding-box overlays on detected areas, store inspection history locally on-device, and generate structured PDF inspection reports.

> **Scope & Safety Notice:** WallScan AI inspects **visible wall surfaces only**. It does not detect hidden structural damage, internal pipes, or electrical wiring, and it does not certify structural safety.

---

## Supported Visible Defect Categories (5)

| Defect | Description |
| --- | --- |
| **Crack** | Visible linear cracks in concrete, plaster, or masonry |
| **Coating Spalling / Peeling** | Peeling paint, blistering, or flaking coating/plaster |
| **Surface Corrosion** | Visible rust, oxidized metal, or rust staining |
| **Dampness / Moisture** | Visible dark moisture patches or water tide-mark stains |
| **Mold / Fungus** | Visible black, dark-green, or fuzzy surface mold growth |

---

## Key Features

- **Camera & Gallery Capture:** Capture live wall photos or import from the device gallery (`camera`, `image_picker`, `path_provider`).
- **AI Visible Surface Analysis:** Detects all 5 visible defects with confidence score, severity, probable cause, dynamic repair recommendations, and tight bounding boxes (English & Hindi).
- **Accurate Bounding-Box Overlay:** Custom `AnnotatedWallImage` maps detection boxes and interactive markers strictly onto the image's rendered rectangle inside `BoxFit.contain`.
- **On-Device History & Filters:** Search, sort, and filter saved scans across all 5 defect types using **Isar** local NoSQL database (`isar_community`).
- **PDF Inspection Reports:** Export and share formatted inspection reports with original + annotated wall imagery (`pdf`, `share_plus`).
- **Per-Device Scan Limit:** Uses `persistent_device_id` to enforce the configured scan limit (no reward ads, no login, no Firebase).
- **Theme & Localization:** Light/Dark themes and **English (`en`) / Hindi (`hi`)** support.
- **Connection & Limit Dialogs:** Clean popups for missing internet connection and reached scan limit.

---

## Technology Stack

| Layer / Capability | Technology |
| --- | --- |
| **Framework & Language** | Flutter & Dart (null-safe) |
| **Target Platforms** | Android & iOS |
| **Architecture** | Clean Architecture + Feature-First + Repository Pattern |
| **State Management** | BLoC / Cubit (`flutter_bloc`) + `equatable` |
| **AI Analysis** | Gemini Flash Vision API *(implementation gitignored)* |
| **Local Database** | Isar (`isar_community`) |
| **Local File Storage** | `path_provider` |
| **Media Capture** | `camera`, `image_picker`, `image` |
| **Report Export** | `pdf`, `share_plus` |
| **Device ID** | `persistent_device_id` |
| **Auth / Cloud DB** | None (no Firebase, no login) |

---

## Architecture Overview

WallScan AI follows **Clean Architecture** with strict layer separation:

- **Presentation Layer:** Pages, reusable widgets, and BLoCs/Cubits (`flutter_bloc` + `equatable`). No business logic inside UI widgets.
- **Domain Layer:** Pure Dart entities (`WallScan`, `WallIssue`), repository contracts, domain exceptions, and service interfaces (`WallAnalysisService`).
- **Data Layer:** Repository implementations (Isar), local storage, PDF report generator, and AI analysis service implementation.

---

## Repository Structure

```text
wallscan_ai/
├── lib/
│   ├── main.dart
│   ├── core/
│   │   ├── config/
│   │   │   └── private_scan_config.example.dart   # Template (real file gitignored)
│   │   ├── localization/                          # EN / HI localization
│   │   ├── routes/                                # Named routes
│   │   ├── services/                              # Isar, image storage, env, device limit
│   │   ├── theme/                                 # Centralized ThemeData (navy & teal)
│   │   └── widgets/                               # Reusable UI (incl. AnnotatedWallImage)
│   └── features/
│       ├── analysis/                              # Domain interface + loading UI
│       │   └── data/services/
│       │       └── gemini_wall_analysis_service.example.dart  # Stub (real file gitignored)
│       ├── home/                                  # Dashboard & stats
│       ├── onboarding/                            # Intro flow
│       ├── report/                                # PDF report service
│       ├── scan_history/                          # Local history, search & 5-class filters
│       ├── scan_result/                           # Results & details views
│       ├── scanner/                               # Camera, gallery & preview
│       ├── settings/                              # Profile, stats, theme & language
│       └── splash/                                # Splash screen
├── portfolio/                                     # Developer portfolio webpage (index.html)
├── test/                                          # Unit & widget tests
└── pubspec.yaml
```

---

## Private Files (Excluded via `.gitignore`)

To keep API keys and core integration logic private in this public repository, the following files are excluded via `.gitignore`:

- `.env`
- `lib/core/config/private_scan_config.dart`
- `lib/features/analysis/data/services/gemini_wall_analysis_service.dart`

Placeholder templates (`*.example.dart`) are included to document the expected interfaces.

---

## Local Setup (Private Copy)

1. Copy the example files to their real filenames (which remain ignored by Git):
   - `lib/core/config/private_scan_config.example.dart` → `private_scan_config.dart`
   - `lib/features/analysis/data/services/gemini_wall_analysis_service.example.dart` → `gemini_wall_analysis_service.dart`
2. Add your API key and desired scan limit in `private_scan_config.dart` (or `.env`).
3. Run:
   ```bash
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   flutter analyze
   flutter test
   flutter run
   ```

---

## Screenshots

> Add your app screenshots under `docs/screenshots/` and link them here:
> - Home Dashboard
> - Camera Scanner & Image Preview
> - Scan Results (Bounding Boxes)
> - Issue Details & PDF Report
> - Scan History (5 Defect Filters)
