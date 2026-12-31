# 10. Client Presentation Documentation — WallScan AI

### A. Project Introduction (1-Minute Pitch)
**WallScan AI** is an offline-first mobile inspection app built with Flutter for Android and iOS. It turns any smartphone into a private, pocket-sized wall surface documentation assistant: capture or import a wall photo, run on-device AI surface defect detection in seconds without internet, review bounding-box highlights and maintenance guidance, save your inspection history locally, and export a formatted PDF report ready to share with contractors, landlords, or clients.

---

### B. Problem and Solution
- **The Problem:** Property owners and inspectors often have dozens of unlabeled wall photos on their phones, no structured way to track cracks or peeling paint over time, and hesitate to upload private home photos to cloud AI services.
- **The Solution:** WallScan AI runs a compact neural network directly on the phone, automatically highlights visible surface cracks, coating spalling/peeling, and surface corrosion, stores every inspection in a fast local database, and generates clean A4 PDF reports on demand.

---

### C. Main Implemented Features
1. **Camera & Gallery Capture:** Take photos or import from the gallery with 90° rotation and custom room/wall labeling.
2. **Offline On-Device AI (`flutter_litert`):** Bundled `YOLOv8n-OSRA INT8` (~5.3 MB) model runs locally on the device CPU in background isolates.
3. **Interactive Visual Results:** Displays bounding boxes, confidence percentages, preliminary visual severity, and practical surface maintenance steps.
4. **Local Scan History (`Isar`):** Real-time dashboard counts, search by room/wall/defect, filter by defect type, sort by date, mark issues resolved, and delete single/all scans.
5. **PDF Report Export:** Generates local A4 PDF reports containing both the original photo and the bounding-box overlay image, shareable via the native OS share sheet.

---

### D. Technical Architecture (Simple Terms)
- **Flutter:** Single codebase for Android and iOS with a custom dark navy & electric teal UI.
- **Clean Architecture + BLoC:** Separates UI screens from business logic (`Cubit` + `Equatable`) and data/AI layers so models or storage can be upgraded independently.
- **LiteRT (`flutter_litert`):** Google's lightweight on-device ML runtime executing the quantized model without internet.
- **Isar + Local File Storage:** High-speed embedded database for metadata paired with app-private file storage for photos and PDFs.

---

### E. User Workflow
Open App → Splash & Onboarding → Home Dashboard → Camera or Gallery → Image Preview (Rotate & Label) → On-Device AI Analysis → Scan Results (Bounding Boxes & Assessment) → Save Scan → Scan History / Issue Details → Export & Share PDF Report.

---

### F. Privacy and Offline Benefits
- **Zero Cloud Uploads:** Wall photos never leave the user's device during scanning.
- **No Internet or API Keys Required:** Works in basements, construction sites, and Airplane Mode.
- **No Login / No Tracking:** Offline-first single-user workspace with zero Firebase or external analytics.

---

### G. Current Limitations (Transparent Client Expectations)
1. **Visible Surface Only:** Cannot see inside walls, detect hidden pipes or electrical wiring, measure crack depth, or certify structural safety.
2. **Trained Classes:** Currently detects **cracks**, **coating spalling/peeling**, and **surface corrosion**. It does **not** currently detect dampness stains or mold spots.
3. **Hardware Testing:** Verified via static analysis, unit/widget tests, and Android debug APK build; live field testing on target physical devices (e.g., OPPO F33 Pro 5G) is the next step.

---

### H. Realistic Future Improvements
1. Train/bundle a dedicated multi-class wall defect model adding **dampness stains** and **mold spots**.
2. Render pixel-level segmentation masks from the model's `160×160×32` prototype output tensor.
3. Add an in-app PDF viewer before sharing and wire Settings toggles (e.g., Imperial/Metric units, grid default) directly into the scanner and results views.
4. Enable optional GPU/NNAPI delegates after stability benchmarking on target Android/iOS hardware.
