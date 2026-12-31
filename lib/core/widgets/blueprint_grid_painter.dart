import 'dart:io';

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Draws the subtle electric-teal architectural blueprint grid used across Stitch hero panels.
class BlueprintGridPainter extends CustomPainter {
  const BlueprintGridPainter({this.cellSize = 32.0, this.opacity = 0.14});

  final double cellSize;
  final double opacity;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.electricTeal.withValues(alpha: opacity)
      ..strokeWidth = 1.0;

    for (double x = 0; x <= size.width; x += cellSize) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y <= size.height; y += cellSize) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant BlueprintGridPainter oldDelegate) {
    return oldDelegate.cellSize != cellSize || oldDelegate.opacity != opacity;
  }
}

/// Renders a local wall image file and safely handles missing/deleted files.
class WallImageView extends StatelessWidget {
  const WallImageView({
    super.key,
    this.imagePath,
    this.sampleVariant = 0,
    this.fit = BoxFit.cover,
  });

  final String? imagePath;
  final int sampleVariant;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    if (imagePath != null && imagePath!.isNotEmpty) {
      final file = File(imagePath!);
      if (file.existsSync()) {
        return Image.file(
          file,
          fit: fit,
          errorBuilder: (context, error, stackTrace) =>
              const _MissingImageFallback(),
        );
      }
    }

    return const _MissingImageFallback();
  }
}

class _MissingImageFallback extends StatelessWidget {
  const _MissingImageFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.navySurface,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.gutterMd),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.broken_image_outlined,
                color: AppColors.onPrimaryContainer.withValues(alpha: 0.7),
                size: 32,
              ),
              const SizedBox(height: AppSpacing.gutterXs),
              Text(
                'Image unavailable',
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(color: AppColors.onPrimaryContainer),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
