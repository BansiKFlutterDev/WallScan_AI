# 05. AI Integration and Scanning Logic — WallScan AI

## 1. On-Device AI Runtime

WallScan AI uses **`flutter_litert` (`^4.5.0`)** to run TensorFlow Lite / LiteRT inference directly on the device CPU (4 threads via `InterpreterOptions()..threads = 4`). No Gemini API, OpenAI API, or external AI backend is used.

---

## 2. Bundled AI Model Specification

| Property | Verified Value |
| --- | --- |
| **Model Name** | YOLOv8n-OSRA (YOLOv8n-seg full-integer quantized) |
| **Asset Path** | `assets/models/surface_defects_yolov8n_int8.tflite` |
| **File Size** | `5,564,091` bytes (~5.31 MB) |
| **Source Repository** | `boobathi-phygit-01/Surface-Defects-Segmentation` (GitHub) |
| **License Status** | No explicit `LICENSE` file in source repo (reference repo: `SIFT-Bolt` / Ultralytics YOLOv8) — **commercial licensing review recommended before commercial distribution**. |
| **Input Tensor** | `int8 [1, 640, 640, 3]` (NHWC RGB, quantized via model `scale` & `zeroPoint`) |
| **Output Tensor 0 (Detections)** | `int8 [1, 39, 8500]` (`4` box values `cx, cy, w, h` + `3` class scores + `32` mask coefficients) |
| **Output Tensor 1 (Prototypes)** | `int8 [1, 160, 160, 32]` (segmentation mask prototypes; currently unused by Dart parser) |
| **Trained Classes** | `0: corrosion`, `1: crack`, `2: Coating spalling` |

### Supported vs. Unsupported Defect Classes

| Defect Category | Supported? | Notes |
| --- | --- | --- |
| **Cracks** | Yes (`crack`) | Mapped to `IssueType.crack` |
| **Peeling Paint / Coating Spalling** | Yes (`Coating spalling`) | Mapped to `IssueType.peelingPaint` |
| **Surface Corrosion** | Yes (`corrosion`) | Mapped to `IssueType.corrosion` |
| **Dampness-like Stains** | **No** | Not a trained class in this model; explicitly disclosed in UI & About screen. |
| **Mold / Fungus Spots** | **No** | Not a trained class in this model; explicitly disclosed in UI & About screen. |
| **Plaster Damage (general)** | Partial | Surface coating spalling is detected; deep plaster delamination is not separately trained. |

---

## 3. Step-by-Step AI Processing Pipeline

Implemented in `LiteRtWallAnalysisService` (`lib/features/analysis/data/services/litert_wall_analysis_service.dart`) and `YoloSurfaceProcessor` (`lib/features/analysis/data/processors/yolo_surface_processor.dart`):

1. **Model Loading (`_ensureInterpreter`):**
   - Loads `assets/models/surface_defects_yolov8n_int8.tflite` via `Interpreter.fromAsset(..., options: InterpreterOptions()..threads = 4)`.
   - Reads `inputTensor.params` (`scale`, `zeroPoint`) and `detTensor.params` (`scale`, `zeroPoint`, `shape`).
   - Progress callback: `0.15` (`'Loading LiteRT INT8 model…'`).
2. **Background Preprocessing (`Isolate.run(() => YoloSurfaceProcessor.preprocessWallImage(...))`):**
   - Decodes JPEG/PNG bytes (`img.decodeImage`).
   - Applies EXIF orientation (`img.bakeOrientation`) and user rotation (`rotationTurns * 90°`).
   - Downscales images exceeding `1600px` on either side to bound memory usage.
   - Letterboxes to `640×640` preserving aspect ratio (`r = min(640/h, 640/w)`), filling padding with `114`.
   - Quantizes RGB pixels into `Int8List(640 * 640 * 3)` using `(pixel / (255.0 * inputScale) + inputZeroPoint).round().clamp(-128, 127)`.
   - Progress callback: `0.40` (`'Preprocessing & letterboxing image…'`).
3. **On-Device Inference:**
   - Copies preprocessed bytes directly to `inputTensor.data` and calls `interpreter.invoke()`.
   - Copies raw output bytes via `detTensor.data.sublist(0)`.
   - Progress callback: `0.70` (`'Running on-device LiteRT inference…'`).
4. **Background Output Parsing & NMS (`Isolate.run(() => YoloSurfaceProcessor.parseYoloDetections(...))`):**
   - Dequantizes `int8` output values via `(q - outputZeroPoint) * outputScale`.
   - Iterates all `8500` anchors, selects the highest class score among the 3 classes, and filters by `confidenceThreshold = 0.28`.
   - Applies Non-Maximum Suppression (NMS) with `iouThreshold = 0.45` (max 12 detections).
   - Maps `xyxy` coordinates from `640×640` letterbox space back to normalized `[0.0, 1.0]` original image coordinates: `((x - padLeft) / letterboxScale) / originalWidth`.
   - Progress callback: `0.90` (`'Mapping detections to image coordinates…'`).
5. **Result Construction (`_buildWallScan`):**
   - Computes preliminary severity (`estimateSeverity`) from detected normalized box area ratio and model confidence.
   - Computes `conditionScore` (`100 - penalty`, min `20`) and `ScanCondition` (`clear`, `monitor`, `attentionNeeded`).
   - If 0 detections pass threshold, returns `issues: []` and `badgeText: 'No Detection'` without fabricating results.
   - Progress callback: `1.0` (`'Inspection complete'`).

---

## 4. What Is Incomplete / Future AI Work

- **Segmentation Mask Rendering:** `outputTensors` includes the `[1, 160, 160, 32]` mask prototypes tensor, which is not yet multiplied with the 32 mask coefficients to render pixel-level masks.
- **Dampness & Mold Detection:** Requires training or bundling a dedicated TFLite model for moisture stains and mold spores.
- **GPU / NNAPI Acceleration:** Currently uses CPU (`4` threads) for maximum stability across Android/iOS; GPU/NNAPI delegates are not yet enabled.
