import 'dart:io';
import 'dart:typed_data';

import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../scan_result/domain/entities/wall_issue.dart';
import '../../../scan_result/domain/entities/wall_scan.dart';

/// Generates and shares local PDF inspection reports using real saved scan data,
/// including both the original wall image and the detection overlay image.
class PdfReportService {
  const PdfReportService();

  Future<String> generateAndSaveReport(WallScan scan) async {
    final pdf = pw.Document();

    pw.MemoryImage? originalImage;
    pw.MemoryImage? overlayImage;

    if (scan.imagePath != null && scan.imagePath!.isNotEmpty) {
      final file = File(scan.imagePath!);
      if (await file.exists()) {
        final rawBytes = await file.readAsBytes();
        originalImage = pw.MemoryImage(rawBytes);

        if (scan.issues.any((i) => i.hasBoundingBox)) {
          final annotatedBytes = _renderBoundingBoxOverlay(
            rawBytes,
            scan.issues,
          );
          if (annotatedBytes != null) {
            overlayImage = pw.MemoryImage(annotatedBytes);
          }
        }
      }
    }

    const navy = PdfColor.fromInt(0xFF0A192F);
    const teal = PdfColor.fromInt(0xFF0F766E);
    const lightSurface = PdfColor.fromInt(0xFFF7F9FC);
    const borderColor = PdfColor.fromInt(0xFFCBD5E1);
    const mutedText = PdfColor.fromInt(0xFF475569);

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(28),
        build: (context) => [
          // Header Banner
          pw.Container(
            padding: const pw.EdgeInsets.all(18),
            decoration: pw.BoxDecoration(
              color: navy,
              borderRadius: pw.BorderRadius.circular(12),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'WallScan AI',
                      style: pw.TextStyle(
                        color: PdfColors.white,
                        fontSize: 20,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      'On-Device Visible Wall Surface Inspection Report',
                      style: const pw.TextStyle(
                        color: PdfColor.fromInt(0xFFA8C0E0),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    pw.Text(
                      scan.scanCode,
                      style: pw.TextStyle(
                        color: const PdfColor.fromInt(0xFF00E5CC),
                        fontSize: 11,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      scan.timestampLabel,
                      style: const pw.TextStyle(
                        color: PdfColors.white,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 14),

          // Inspection Limitations & Disclaimer
          pw.Container(
            padding: const pw.EdgeInsets.all(12),
            decoration: pw.BoxDecoration(
              color: const PdfColor.fromInt(0xFFCCFBF1),
              borderRadius: pw.BorderRadius.circular(8),
              border: pw.Border.all(color: teal, width: 0.8),
            ),
            child: pw.Text(
              'INSPECTION LIMITATIONS: ${AppConstants.safetyDisclaimer}',
              style: const pw.TextStyle(
                color: PdfColor.fromInt(0xFF0F4C46),
                fontSize: 9.5,
              ),
            ),
          ),
          pw.SizedBox(height: 16),

          // Original & Detection Overlay Images
          if (originalImage != null) ...[
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'Original Wall Image',
                        style: pw.TextStyle(
                          fontSize: 10,
                          fontWeight: pw.FontWeight.bold,
                          color: navy,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.ClipRRect(
                        horizontalRadius: 8,
                        verticalRadius: 8,
                        child: pw.Image(
                          originalImage,
                          height: 160,
                          fit: pw.BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                ),
                if (overlayImage != null) ...[
                  pw.SizedBox(width: 14),
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          'Detection Overlay Image',
                          style: pw.TextStyle(
                            fontSize: 10,
                            fontWeight: pw.FontWeight.bold,
                            color: navy,
                          ),
                        ),
                        pw.SizedBox(height: 4),
                        pw.ClipRRect(
                          horizontalRadius: 8,
                          verticalRadius: 8,
                          child: pw.Image(
                            overlayImage,
                            height: 160,
                            fit: pw.BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
            pw.SizedBox(height: 16),
          ],

          // Preliminary Assessment Summary
          pw.Container(
            padding: const pw.EdgeInsets.all(14),
            decoration: pw.BoxDecoration(
              color: lightSurface,
              borderRadius: pw.BorderRadius.circular(10),
              border: pw.Border.all(color: borderColor),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  '${scan.roomName} · ${scan.wallLabel}',
                  style: pw.TextStyle(
                    fontSize: 15,
                    fontWeight: pw.FontWeight.bold,
                    color: navy,
                  ),
                ),
                pw.SizedBox(height: 6),
                pw.Text(
                  'Scan ID: ${scan.id}',
                  style: const pw.TextStyle(fontSize: 9.5, color: mutedText),
                ),
                pw.SizedBox(height: 6),
                pw.Text(
                  'Visual Condition Assessment Score: ${scan.conditionScore} / 100',
                  style: pw.TextStyle(
                    fontSize: 12,
                    fontWeight: pw.FontWeight.bold,
                    color: teal,
                  ),
                ),
                pw.SizedBox(height: 4),
                pw.Text(
                  'Detected Issues: ${scan.issues.length} · Analysis Confidence: ${scan.confidence}%',
                  style: const pw.TextStyle(fontSize: 10, color: mutedText),
                ),
                pw.SizedBox(height: 6),
                pw.Text(
                  'Summary: ${scan.summaryText}',
                  style: const pw.TextStyle(fontSize: 10.5, color: navy),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 18),

          pw.Text(
            'Detected Surface Issues (${scan.issues.length})',
            style: pw.TextStyle(
              fontSize: 14,
              fontWeight: pw.FontWeight.bold,
              color: navy,
            ),
          ),
          pw.SizedBox(height: 10),

          if (scan.issues.isEmpty)
            pw.Text(
              'No visible crack, coating spalling / peeling, corrosion, dampness, or mold was detected above the confidence threshold. '
              'This does not certify that the wall is safe or free from hidden damage or structural issues.',
              style: const pw.TextStyle(fontSize: 10.5, color: mutedText),
            )
          else
            ...scan.issues.map(
              (issue) => pw.Container(
                margin: const pw.EdgeInsets.only(bottom: 10),
                padding: const pw.EdgeInsets.all(12),
                decoration: pw.BoxDecoration(
                  borderRadius: pw.BorderRadius.circular(8),
                  border: pw.Border.all(color: borderColor),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          '#${issue.markerNumber} ${issue.title}',
                          style: pw.TextStyle(
                            fontSize: 12,
                            fontWeight: pw.FontWeight.bold,
                            color: navy,
                          ),
                        ),
                        pw.Text(
                          '${issue.severity.name.toUpperCase()} · ${issue.confidence}%',
                          style: pw.TextStyle(
                            fontSize: 9.5,
                            fontWeight: pw.FontWeight.bold,
                            color: teal,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      issue.summary,
                      style: const pw.TextStyle(fontSize: 10, color: mutedText),
                    ),
                    if (issue.repairSteps.isNotEmpty) ...[
                      pw.SizedBox(height: 4),
                      pw.Text(
                        'Maintenance Recommendations: ${issue.repairSteps.join(" ")}',
                        style: const pw.TextStyle(fontSize: 9.5, color: navy),
                      ),
                    ],
                  ],
                ),
              ),
            ),
        ],
      ),
    );

    final docsDir = await getApplicationDocumentsDirectory();
    final reportsDir = Directory('${docsDir.path}/wallscan_reports');
    if (!await reportsDir.exists()) {
      await reportsDir.create(recursive: true);
    }
    final safeId = scan.id.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
    final filePath = '${reportsDir.path}/report_$safeId.pdf';
    final file = File(filePath);
    await file.writeAsBytes(await pdf.save());
    return filePath;
  }

  Uint8List? _renderBoundingBoxOverlay(
    Uint8List rawBytes,
    List<WallIssue> issues,
  ) {
    final decoded = img.decodeImage(rawBytes);
    if (decoded == null) return null;
    final oriented = img.bakeOrientation(decoded);
    final w = oriented.width;
    final h = oriented.height;

    for (final issue in issues) {
      if (!issue.hasBoundingBox) continue;
      final x1 = (issue.bboxLeft! * w).round().clamp(0, w - 1);
      final y1 = (issue.bboxTop! * h).round().clamp(0, h - 1);
      final x2 = (issue.bboxRight! * w).round().clamp(0, w - 1);
      final y2 = (issue.bboxBottom! * h).round().clamp(0, h - 1);

      final color = issue.severity == IssueSeverity.high
          ? img.ColorRgb8(220, 38, 38)
          : img.ColorRgb8(0, 229, 204);

      img.drawRect(
        oriented,
        x1: x1,
        y1: y1,
        x2: x2,
        y2: y2,
        color: color,
        thickness: (w / 180).round().clamp(3, 8),
      );
    }
    return Uint8List.fromList(img.encodeJpg(oriented, quality: 88));
  }

  Future<void> shareReport(WallScan scan) async {
    final path = await generateAndSaveReport(scan);
    await Share.shareXFiles(
      [XFile(path)],
      subject: 'WallScan AI Report — ${scan.roomName} (${scan.wallLabel})',
      text: 'Visible wall surface inspection report generated by WallScan AI.',
    );
  }
}
