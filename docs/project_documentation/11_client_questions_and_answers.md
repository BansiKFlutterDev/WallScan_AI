# 11. Client Questions and Answers (30+ Q&A) — WallScan AI

1. **Why did you choose Flutter?**
   Flutter allows us to build a single, responsive, high-FPS codebase for both Android and iOS while preserving our custom dark navy and teal design system.
2. **Why did you choose BLoC / Cubit?**
   `flutter_bloc` + `Equatable` cleanly separates UI widgets from AI inference, database queries, and file operations, making the app predictable and unit-testable.
3. **Which database are you using?**
   We use **Isar Community** (`isar_community: ^3.3.0`), an embedded NoSQL database for Flutter.
4. **Why did you choose Isar over SQLite?**
   Isar requires zero SQL boilerplate, supports reactive `.watch()` streams so the Dashboard and History update automatically, and stores embedded lists of issues directly inside each scan record.
5. **How does the AI scanning work?**
   When the user taps **Analyze Wall**, the image is decoded, rotated, letterboxed to `640×640`, and quantized into an `int8` tensor in a background Dart `Isolate`, then executed on-device by `flutter_litert` (`Interpreter.invoke()`), followed by Non-Maximum Suppression (NMS) in a background `Isolate`.
6. **Does it require an API key or subscription?**
   No. All AI inference runs locally using the bundled `.tflite` model—there are zero API keys or recurring cloud AI fees.
7. **Does it work without internet / in Airplane Mode?**
   Yes. Camera/gallery selection, AI inference, saving to Isar, searching history, and generating PDFs all work 100% offline.
8. **Where are the wall images stored?**
   `LocalImageStorageService` copies each captured/selected image into `<app_documents>/wallscan_images/` using `path_provider` so it persists across app restarts.
9. **How is the scan history saved?**
   `IsarScanRepository.saveScan()` writes a `WallScanCollection` record (with embedded `WallIssueEmbedded` items and the local image file path) to `wallscan_ai_db` in Isar.
10. **What defects can the AI model genuinely detect?**
    The bundled `YOLOv8n-OSRA INT8` model detects 3 trained classes: **surface cracks** (`crack`), **coating spalling / peeling** (`Coating spalling`), and **surface corrosion** (`corrosion`).
11. **Can it detect dampness stains or mold spots?**
    Not currently. Those classes are not in the bundled model's training set, and the app explicitly discloses this limitation rather than faking results.
12. **Can the app detect hidden wall damage, pipes, or wiring?**
    No. Standard smartphone RGB cameras can only inspect visible surface patterns; they cannot see inside walls.
13. **Can it measure crack depth or certify structural safety?**
    No. It provides preliminary visual assessments only and never certifies structural safety.
14. **How is the PDF report generated?**
    `PdfReportService` uses the `pdf` package to create an A4 multi-page document embedding the original wall image, a freshly rendered bounding-box overlay image, scan ID, date/time, detected issues, confidence scores, recommendations, and inspection disclaimers.
15. **Where are PDF reports saved and how are they shared?**
    PDFs are saved locally to `<app_documents>/wallscan_reports/report_<id>.pdf` and shared via the native OS share sheet using `share_plus`.
16. **Is user data uploaded to any server or Firebase?**
    No. There is no Firebase, no authentication, and no backend server.
17. **What happens if the AI model fails to load or run?**
    `AnalysisCubit` catches the error and displays a clear error card with a **Retry On-Device Analysis** button—never fake results.
18. **What happens if the AI detects nothing?**
    `ScanResultsScreen` shows **No Visible Defects Detected** (`0` issues) and explicitly notes that no detection does not guarantee the wall is free of hidden issues.
19. **Does the UI freeze during image processing?**
    No. Image decoding, resizing, quantization, and YOLO output parsing/NMS run in background Dart `Isolate.run()` workers.
20. **How big is the AI model?**
    `surface_defects_yolov8n_int8.tflite` is `5,564,091` bytes (~5.31 MB), keeping the APK lightweight.
21. **Does it use CPU or GPU for inference?**
    It uses CPU with 4 threads (`InterpreterOptions()..threads = 4`) for broad stability across Android and iOS devices.
22. **What happens when the user deletes a scan?**
    `IsarScanRepository.deleteScan()` deletes both the Isar database record and the associated local wall image file on disk.
23. **Can the user delete all scan history at once?**
    Yes, via the **Delete All** button in `ScanHistoryScreen` or **Clear Scan History** in `SettingsScreen`, both guarded by confirmation dialogs.
24. **What happens if a user deletes an image file externally?**
    `WallImageView` safely checks `File.existsSync()` and shows an "Image unavailable" fallback without crashing, and `PdfReportService` skips missing images gracefully.
25. **How are bounding boxes mapped back to the original image?**
    `YoloSurfaceProcessor` reverses the `640×640` letterbox padding (`padLeft`, `padTop`) and scale (`letterboxScale`) and normalizes coordinates to `[0.0, 1.0]` relative to the original image width and height.
26. **Can users mark an issue as resolved?**
    Yes, on `ScanDetailsScreen`, tapping **Mark Resolved** toggles `isResolved` and persists the update to Isar if the scan is saved.
27. **Is there a login or user account?**
    No. Per MVP requirements, there is no authentication or login.
28. **Are Android and iOS permissions configured?**
    Yes: `CAMERA` in `AndroidManifest.xml`, and `NSCameraUsageDescription` + `NSPhotoLibraryUsageDescription` in `ios/Runner/Info.plist`.
29. **What tests currently exist?**
    `test/widget_test.dart` tests image preprocessing (`640×640` INT8 tensor), YOLO output parsing & coordinate mapping, `ScanResultCubit`/`ScanHistoryCubit` storage & filtering, and `WallScanApp` Splash-to-Onboarding navigation (all 4 passing).
30. **Has the Android APK been built and verified?**
    Yes, `flutter build apk --debug --no-pub` succeeded and produced `build\app\outputs\flutter-apk\app-debug.apk`.
