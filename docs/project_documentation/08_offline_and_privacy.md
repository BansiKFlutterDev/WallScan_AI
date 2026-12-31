# 08. Offline Functionality, Permissions, and Privacy — WallScan AI

## 1. Offline-First & Airplane Mode Behavior

- **100% Offline Core Functionality:** Camera capture, gallery selection, LiteRT AI inference (`surface_defects_yolov8n_int8.tflite` bundled in `assets/models/`), Isar database persistence, scan history search/filter/delete, and PDF generation/local saving all work **without internet** and in **Airplane Mode**.
- **No External APIs / No Keys / No Firebase:** There are zero HTTP AI endpoints, zero API keys, zero Firebase SDKs, and zero login/authentication flows in the codebase.
- **Google Fonts Fallback:** `google_fonts` (`^6.2.1`) caches fonts if fetched online and falls back gracefully to system fonts when offline without throwing errors.
- **PDF Sharing (`share_plus`):** Generating and saving the PDF locally works offline; sharing to external apps (e.g., email/messaging) depends on the target receiving app.

---

## 2. Camera, Gallery, and Platform Permissions

### Android (`android/app/src/main/AndroidManifest.xml`)
- Declares `<uses-permission android:name="android.permission.CAMERA" />`.
- Uses `image_picker` (`^1.1.2`), which delegates gallery selection on modern Android to the Android Photo Picker (no broad storage permission required).

### iOS (`ios/Runner/Info.plist`)
- Declares `NSCameraUsageDescription`: *"WallScan AI uses the camera to capture visible wall surfaces for inspection."*
- Declares `NSPhotoLibraryUsageDescription`: *"WallScan AI accesses your photo library so you can select wall images for inspection."*

---

## 3. Data Privacy & Local Security

- **Where Data Lives:** All wall images (`<app_docs>/wallscan_images/`), Isar database files (`<app_docs>/wallscan_ai_db.isar`), and PDF reports (`<app_docs>/wallscan_reports/`) reside in the OS-sandboxed application documents directory.
- **Image Lifecycle:**
  - Deleting an individual scan (`IsarScanRepository.deleteScan`) or clearing all history (`IsarScanRepository.clearAllScans`) also deletes the associated local wall image file from disk.
  - Personal wall images **never leave the device** unless the user explicitly taps **Export PDF Report** and chooses an external share target.
- **Security Note:** Isar database files and app-private image/PDF files are protected by standard Android/iOS app sandboxing and device encryption, not an app-level PIN or custom encryption key.
