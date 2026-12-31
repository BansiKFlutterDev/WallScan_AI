# WallScan AI — Permanent Project Rules

These rules govern all architecture, implementation, UI/UX, AI safety, and development practices for **WallScan AI**.

---

## 1. Project Identity

- **Project:** WallScan AI
- **Platform:** Android and iOS
- **Framework:** Flutter & Dart
- **Purpose:** AI-powered visible wall surface inspection.

---

## 2. Architecture

- **Clean Architecture:** Strictly separate **Presentation**, **Domain**, and **Data** layers.
  - **Presentation:** Pages, reusable widgets, and BLoC (`Bloc` / `Cubit`, `Event`, `State`). No business logic or direct data-source calls inside UI widgets.
  - **Domain:** Entities, repository interfaces (abstract contracts), and use cases. Pure Dart—no Flutter UI or storage-package imports.
  - **Data:** Repository implementations, data sources (local DB, file storage, camera/image picker, PDF generator, AI/analysis service), and data models/mappers.
- **Feature-First Folder Structure:** Organize code by feature (e.g., `lib/features/<feature_name>/{presentation,domain,data}`) alongside shared `lib/core/` utilities, theme, constants, and widgets.
- **State Management:** Use **BLoC + Equatable** (`flutter_bloc`, `equatable`) for predictable state transitions and value equality.
- **Repository Pattern:** All data access flows through domain repository abstractions implemented in the data layer.

---

## 3. Technology Stack & Scope Constraints

- **Isar:** Local NoSQL database for persisting inspection records, findings, and metadata.
- **Path Provider:** Local file system storage for captured wall images and generated reports.
- **Image Picker / Camera:** Wall image capture and gallery selection.
- **PDF Package:** On-device generation of shareable/exportable inspection reports.
- **No Firebase in Initial MVP:** Do not add Firebase services or cloud backend dependencies in the initial MVP.
- **No Authentication or Login:** The MVP is offline-first and single-user with no sign-in, registration, or auth flows.

---

## 4. Coding Standards

- Follow **Effective Dart** guidelines and project lints (`analysis_options.yaml`).
- Use sound **null safety** throughout; avoid unsafe `!` assertions where nullable handling is appropriate.
- Write **reusable widgets** and extract shared UI components instead of duplicating widget trees.
- Avoid duplicate code; extract shared helpers, mappers, and base utilities.
- Use meaningful, descriptive class, variable, and file names (`snake_case.dart` for files, `UpperCamelCase` for types, `lowerCamelCase` for members).
- Keep business logic out of UI widgets; delegate all logic to BLoCs and use cases.
- Handle **loading**, **success**, **empty**, and **error** states explicitly in every feature.
- Avoid unnecessary third-party dependencies; justify any new package before adding it.
- **Centralized Styling:** Never hardcode colors or typography styles throughout the app. Define and consume all colors, text styles, and component themes via centralized `ThemeData` (and theme extensions/tokens in `lib/core/theme/`).

---

## 5. UI/UX Rules

- Follow the existing **Google Stitch** designs faithfully.
- Maintain the **dark navy and teal** premium theme.
- Keep all layouts **responsive** across different Android and iOS screen sizes and safe areas.
- Use consistent spacing, typography, buttons, and cards across all screens.
- Do not redesign approved screens without explicit permission.

---

## 6. AI Safety & Accuracy Rules

- **Never display fake AI detection as real analysis.**
- **Clearly label demo/sample results** whenever sample, mock, or placeholder inspection data is shown.
- **Do not claim to detect hidden wall damage, pipes, or wiring.** WallScan AI inspects **visible** surface conditions only.
- **Do not certify structural safety.** Inspection outputs are informational visual assessments, not engineering or structural certifications.

---

## 7. Development Workflow Rules

- **Inspect existing code** before modifying or extending it.
- **Do not overwrite working features** unnecessarily.
- Run `flutter analyze` after every implementation change.
- Fix all analyzer errors and warnings before considering a feature complete.
- Maintain full **Android and iOS compatibility** (permissions, file paths, camera/gallery behavior, and platform-safe APIs).
