import 'dart:io';

import 'package:flutter/material.dart';

import '../../features/scan_result/domain/entities/wall_issue.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import 'blueprint_grid_painter.dart';

/// Renders a wall inspection image with bounding boxes and optional markers
/// mapped strictly onto the image's **actual rendered rectangle** inside
/// `BoxFit.contain`, preventing distortion or boxes spilling into letterbox bars.
class AnnotatedWallImage extends StatefulWidget {
  const AnnotatedWallImage({
    super.key,
    required this.imagePath,
    required this.issues,
    this.onMarkerTap,
    this.bottomOverlay,
    this.showMarkers = false,
  });

  final String? imagePath;
  final List<WallIssue> issues;
  final ValueChanged<WallIssue>? onMarkerTap;
  final Widget? bottomOverlay;
  final bool showMarkers;

  @override
  State<AnnotatedWallImage> createState() => _AnnotatedWallImageState();
}

class _AnnotatedWallImageState extends State<AnnotatedWallImage> {
  Size? _imageSize;
  ImageStream? _imageStream;
  ImageStreamListener? _listener;

  @override
  void initState() {
    super.initState();
    _resolveImageSize();
  }

  @override
  void didUpdateWidget(covariant AnnotatedWallImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imagePath != widget.imagePath) {
      _detachListener();
      _imageSize = null;
      _resolveImageSize();
    }
  }

  void _resolveImageSize() {
    final path = widget.imagePath;
    if (path == null || path.isEmpty) return;

    final file = File(path);
    if (!file.existsSync()) return;

    final provider = FileImage(file);
    final stream = provider.resolve(const ImageConfiguration());
    final listener = ImageStreamListener(
      (ImageInfo info, bool _) {
        if (!mounted) return;
        final newSize = Size(
          info.image.width.toDouble(),
          info.image.height.toDouble(),
        );
        if (_imageSize != newSize) {
          setState(() => _imageSize = newSize);
        }
      },
      onError: (_, _) {
        // Keep null so fallback uses container bounds safely.
      },
    );
    _imageStream = stream;
    _listener = listener;
    stream.addListener(listener);
  }

  void _detachListener() {
    if (_imageStream != null && _listener != null) {
      _imageStream!.removeListener(_listener!);
    }
    _imageStream = null;
    _listener = null;
  }

  @override
  void dispose() {
    _detachListener();
    super.dispose();
  }

  Rect _computeImageRect(Size containerSize) {
    if (_imageSize == null ||
        _imageSize!.width <= 0 ||
        _imageSize!.height <= 0) {
      return Offset.zero & containerSize;
    }
    final fitted = applyBoxFit(BoxFit.contain, _imageSize!, containerSize);
    return Alignment.center.inscribe(
      fitted.destination,
      Offset.zero & containerSize,
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final containerSize = Size(
          constraints.maxWidth,
          constraints.maxHeight,
        );
        final imageRect = _computeImageRect(containerSize);
        final boxedIssues = widget.issues
            .where((i) => i.hasBoundingBox)
            .toList(growable: false);

        return Stack(
          fit: StackFit.expand,
          children: [
            WallImageView(
              imagePath: widget.imagePath,
              fit: BoxFit.contain,
            ),
            if (boxedIssues.isNotEmpty)
              CustomPaint(
                painter: _FittedDetectionBoxesPainter(
                  issues: boxedIssues,
                  imageRect: imageRect,
                ),
              ),
            if (widget.showMarkers && widget.onMarkerTap != null)
              ...boxedIssues.map((issue) {
                final rawLeft =
                    imageRect.left + (issue.bboxLeft! * imageRect.width);
                final rawTop =
                    imageRect.top + (issue.bboxTop! * imageRect.height);
                final maxLeft = (imageRect.right - 96).clamp(
                  imageRect.left,
                  containerSize.width - 64,
                );
                final maxTop = (imageRect.bottom - 38).clamp(
                  imageRect.top,
                  containerSize.height - 38,
                );
                final left = rawLeft.clamp(imageRect.left + 4, maxLeft);
                final top = rawTop.clamp(imageRect.top + 4, maxTop);
                final color = _colorForSeverity(issue.severity);

                return Positioned(
                  left: left,
                  top: top,
                  child: GestureDetector(
                    onTap: () => widget.onMarkerTap!(issue),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.gutterSm,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.navyDeep.withValues(alpha: 0.90),
                        borderRadius: BorderRadius.circular(AppRadii.full),
                        border: Border.all(color: color, width: 1.5),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 18,
                            height: 18,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '${issue.markerNumber}',
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(
                                    color: AppColors.onPrimary,
                                    fontSize: 10,
                                  ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            issue.shortLabel,
                            style: Theme.of(context).textTheme.labelSmall
                                ?.copyWith(
                                  color: AppColors.onPrimary,
                                  fontSize: 11,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ?widget.bottomOverlay,
          ],
        );
      },
    );
  }

  static Color _colorForSeverity(IssueSeverity severity) {
    switch (severity) {
      case IssueSeverity.high:
        return AppColors.error;
      case IssueSeverity.moderate:
        return AppColors.electricTeal;
      case IssueSeverity.low:
        return AppColors.turquoise;
    }
  }
}

class _FittedDetectionBoxesPainter extends CustomPainter {
  const _FittedDetectionBoxesPainter({
    required this.issues,
    required this.imageRect,
  });

  final List<WallIssue> issues;
  final Rect imageRect;

  @override
  void paint(Canvas canvas, Size size) {
    for (final issue in issues) {
      if (!issue.hasBoundingBox) continue;
      final rect = Rect.fromLTRB(
        imageRect.left + issue.bboxLeft! * imageRect.width,
        imageRect.top + issue.bboxTop! * imageRect.height,
        imageRect.left + issue.bboxRight! * imageRect.width,
        imageRect.top + issue.bboxBottom! * imageRect.height,
      );
      final color = issue.severity == IssueSeverity.high
          ? AppColors.error
          : (issue.severity == IssueSeverity.moderate
                ? AppColors.electricTeal
                : AppColors.turquoise);

      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(8)),
        Paint()..color = color.withValues(alpha: 0.14),
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(8)),
        Paint()
          ..color = color
          ..strokeWidth = 2.4
          ..style = PaintingStyle.stroke,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _FittedDetectionBoxesPainter oldDelegate) =>
      oldDelegate.issues != issues || oldDelegate.imageRect != imageRect;
}
