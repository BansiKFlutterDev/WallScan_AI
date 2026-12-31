# 04. Database and Local Storage — WallScan AI

## 1. Why Isar Was Selected

WallScan AI uses **Isar Community** (`isar_community: ^3.3.0` + `isar_community_flutter_libs: ^3.3.0`) because:
- It is a fast, embedded, zero-SQL NoSQL database designed for Flutter mobile apps.
- It supports **reactive `.watch()` streams**, allowing `HomeDashboardScreen` and `ScanHistoryScreen` to automatically update whenever a scan is saved, updated, or deleted.
- It supports **embedded objects** (`@embedded`), allowing a `WallScanCollection` to store its `List<WallIssueEmbedded>` directly without complex SQL joins.
- The `isar_community` fork includes Android Gradle Plugin (AGP 8+/9+) `namespace` support, whereas the unmaintained legacy `isar` package fails to compile on modern AGP.

---

## 2. Database Initialization (`lib/core/services/isar_service.dart`)

`IsarService` is a singleton (`IsarService.instance`) that opens the database lazily on first access to `IsarService.instance.db`:
- Directory: `await getApplicationDocumentsDirectory()` (via `path_provider`).
- Database name: `'wallscan_ai_db'`.
- Registered schemas: `[WallScanCollectionSchema, AppSettingsCollectionSchema]`.

---

## 3. Collections & Schema Definitions

### A. `WallScanCollection` (`lib/features/scan_result/data/models/wall_scan_collection.dart`)

| Field | Dart / Isar Type | Notes / Index |
| --- | --- | --- |
| `isarId` | `Id` (`Isar.autoIncrement`) | Primary auto-increment key |
| `scanId` | `String` | `@Index(unique: true, replace: true)` — e.g. `scan-173547...` |
| `scanCode` | `String` | Human-readable code, e.g. `SCAN #WS-4821 · DEC 29` |
| `roomName` | `String` | Room portion of location label |
| `wallLabel` | `String` | Wall portion of location label |
| `timestampLabel` | `String` | Formatted date/time string |
| `createdAt` | `DateTime` | `@Index()` — used for `sortByCreatedAtDesc()` |
| `conditionScore` | `int` | Preliminary score (`20`–`100`) |
| `condition` | `ScanCondition` (`@Enumerated(EnumType.name)`) | `attentionNeeded`, `monitor`, `clear` |
| `areaSqMeters` | `double` | Currently `0.0` (RGB camera cannot measure physical area) |
| `confidence` | `double` | Average detection confidence (`0.0`–`100.0`) |
| `summaryText` | `String` | Summary of detected categories or no-detection message |
| `badgeText` | `String` | Badge text, e.g. `2 Areas` or `No Detection` |
| `sampleVariant` | `int` | Legacy field (`0`) |
| `imagePath` | `String?` | Absolute local path to the persisted wall image file |
| `isSampleDemo` | `bool` | `false` for all LiteRT scans |
| `issues` | `List<WallIssueEmbedded>` | Embedded list of detected surface issues |

### B. `WallIssueEmbedded` (`@embedded` inside `WallScanCollection`)

Stores `id`, `markerNumber`, `type` (`IssueType` enum), `title`, `shortLabel`, `severity` (`IssueSeverity` enum), `summary`, `dimensions`, `confidence`, `substrateLayer`, `orientation`, `actionWindow`, `probableCause`, `repairSteps` (`List<String>`), normalized bounding box coordinates (`bboxLeft`, `bboxTop`, `bboxRight`, `bboxBottom` as `double?`), and `isResolved` (`bool`).

### C. `AppSettingsCollection` (`lib/features/settings/data/models/app_settings_collection.dart`)

| Field | Type | Default |
| --- | --- | --- |
| `id` | `Id` | Fixed singleton ID `1` |
| `lidarAssist` | `bool` | `true` |
| `highSensitivityDampness` | `bool` | `true` |
| `autoAlignGrid` | `bool` | `false` |
| `useMetricUnits` | `bool` | `true` |

---

## 4. Repository CRUD Operations (`IsarScanRepository`)

Located in `lib/features/scan_result/data/repositories/isar_scan_repository.dart`:
- **Create / Update (`saveScan` / `updateScan`):** Converts `WallScan` to `WallScanCollection.fromDomain(scan)` and executes `isar.wallScanCollections.put(model)` inside `isar.writeTxn(...)`. Because `scanId` has `@Index(unique: true, replace: true)`, updating a scan (e.g., marking an issue `isResolved`) replaces the existing record cleanly.
- **Read (`getScanHistory`):** Queries `isar.wallScanCollections.where().sortByCreatedAtDesc().findAll()` and maps each record via `.toDomain()`.
- **Watch (`watchScanHistory`):** Returns `isar.wallScanCollections.where().sortByCreatedAtDesc().watch(fireImmediately: true)` mapped to `List<WallScan>`.
- **Delete Single (`deleteScan(scanId)`):** Finds the record by `scanIdEqualTo(scanId)`, deletes the associated local image file via `LocalImageStorageService.deleteImageIfExists(existing.imagePath)`, and deletes the Isar record.
- **Delete All (`clearAllScans()`):** Iterates through all records, deletes each stored image file, and calls `isar.wallScanCollections.clear()`.

---

## 5. File Storage vs. Database Records

Isar stores **metadata and file path strings**—never raw image bytes or PDF bytes.

| Artifact | Storage Location (`getApplicationDocumentsDirectory()`) | Managed By | Persistence Behavior |
| --- | --- | --- | --- |
| **Isar Database** | `<app_docs>/wallscan_ai_db.isar` | `IsarService` | Persists across app restarts. |
| **Captured / Selected Wall Images** | `<app_docs>/wallscan_images/wall_<timestamp>.<ext>` | `LocalImageStorageService.persistImage()` | Copied from OS temp cache so it survives app restarts and cache clears. |
| **Annotated Overlay Images** | Rendered transiently in memory when generating PDFs | `PdfReportService._renderBoundingBoxOverlay()` | Not saved as separate image files on disk; embedded directly in the PDF. |
| **Generated PDF Reports** | `<app_docs>/wallscan_reports/report_<safeId>.pdf` | `PdfReportService.generateAndSaveReport()` | Saved locally on-device; deleted only if app data is cleared. |

### Missing Image Handling
If a stored `imagePath` file is missing or deleted from disk:
- `WallImageView` (`lib/core/widgets/blueprint_grid_painter.dart`) checks `File(imagePath!).existsSync()` and safely renders `_MissingImageFallback` ("Image unavailable") without crashing.
- `PdfReportService` checks `await file.exists()` before reading bytes, generating the PDF without the image if the file is missing.
