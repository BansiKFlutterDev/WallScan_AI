import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/localization/app_localizations.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/services/device_scan_limit_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/blueprint_grid_painter.dart';
import '../../../../core/widgets/turquoise_cta_button.dart';
import '../bloc/scanner_cubit.dart';

/// Image Preview Screen matching Stitch `ImagePreview.html`.
class ImagePreviewScreen extends StatefulWidget {
  const ImagePreviewScreen({super.key, required this.args});

  final ScannerPreviewArgs args;

  @override
  State<ImagePreviewScreen> createState() => _ImagePreviewScreenState();
}

class _ImagePreviewScreenState extends State<ImagePreviewScreen> {
  late String _wallLocation;
  String? _imageDimensions;

  static const _quickLocations = [
    'Living Room · North Wall',
    'Master Bath · Ceiling Corner',
    'Entry Hallway · Baseboard',
    'Guest Bedroom · East Wall',
    'Kitchen · Sink Wall',
  ];

  @override
  void initState() {
    super.initState();
    _wallLocation = widget.args.wallLocation;
    _loadImageMetadata();
  }

  Future<void> _loadImageMetadata() async {
    final path = widget.args.imagePath;
    if (path == null || path.isEmpty) return;
    try {
      final file = File(path);
      if (!await file.exists()) return;
      final buffer = await ui.ImmutableBuffer.fromFilePath(path);
      final descriptor = await ui.ImageDescriptor.encoded(buffer);
      final dims = '${descriptor.width}×${descriptor.height}';
      descriptor.dispose();
      buffer.dispose();
      if (mounted) {
        setState(() => _imageDimensions = dims);
      }
    } catch (_) {
      // Keep UI clean if image metadata cannot be read.
    }
  }

  Future<void> _editLocation() async {
    final controller = TextEditingController(text: _wallLocation);
    final updated = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.navySurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.xxl)),
      ),
      builder: (ctx) {
        final textTheme = Theme.of(ctx).textTheme;
        return Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.pageMargin,
            AppSpacing.gutterLg,
            AppSpacing.pageMargin,
            MediaQuery.viewInsetsOf(ctx).bottom + AppSpacing.gutterXl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ctx.l10n.wallLocationLabel,
                style: textTheme.headlineMedium?.copyWith(
                  color: AppColors.onPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              TextField(
                controller: controller,
                style: const TextStyle(color: AppColors.onPrimary),
                decoration: InputDecoration(
                  hintText: ctx.l10n.wallLocationHint,
                  hintStyle: const TextStyle(
                    color: AppColors.onPrimaryContainer,
                  ),
                  filled: true,
                  fillColor: AppColors.navyDeep,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadii.md),
                    borderSide: const BorderSide(color: AppColors.navyElevated),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Wrap(
                spacing: AppSpacing.gutterSm,
                runSpacing: AppSpacing.gutterSm,
                children: _quickLocations.map((loc) {
                  return ActionChip(
                    label: Text(loc),
                    backgroundColor: AppColors.navyDeep,
                    labelStyle: textTheme.labelSmall?.copyWith(
                      color: AppColors.electricTeal,
                    ),
                    side: BorderSide(
                      color: AppColors.electricTeal.withValues(alpha: 0.35),
                    ),
                    onPressed: () => Navigator.of(ctx).pop(loc),
                  );
                }).toList(),
              ),
              const SizedBox(height: AppSpacing.gutterLg),
              TurquoiseCtaButton(
                label: ctx.l10n.saveLocation,
                onPressed: () => Navigator.of(ctx).pop(controller.text.trim()),
              ),
            ],
          ),
        );
      },
    );

    if (updated != null && updated.isNotEmpty && mounted) {
      setState(() => _wallLocation = updated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return BlocProvider(
      create: (_) => ScannerCubit(),
      child: BlocBuilder<ScannerCubit, ScannerState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.navyDeep,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.pageMargin,
                  vertical: AppSpacing.gutterLg,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Top Bar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _PreviewCircleButton(
                          icon: Icons.arrow_back_rounded,
                          onTap: () => Navigator.of(context).pop(),
                        ),
                        Text(
                          l10n.capturePreview,
                          style: textTheme.headlineMedium?.copyWith(
                            color: AppColors.onPrimary,
                          ),
                        ),
                        _PreviewCircleButton(
                          icon: Icons.rotate_90_degrees_cw_rounded,
                          onTap: () =>
                              context.read<ScannerCubit>().rotatePreview(),
                        ),
                      ],
                    ),

                    // Oversized Wall Preview & AI Pre-Flight Card
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.gutterLg,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    AppRadii.xxl,
                                  ),
                                  border: Border.all(
                                    color: AppColors.navyElevated,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.45,
                                      ),
                                      blurRadius: 36,
                                      offset: const Offset(0, 18),
                                    ),
                                  ],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                    AppRadii.xxl,
                                  ),
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      RotatedBox(
                                        quarterTurns: state.rotationTurns,
                                        child: WallImageView(
                                          imagePath: widget.args.imagePath,
                                          sampleVariant:
                                              widget.args.sampleVariant,
                                        ),
                                      ),
                                      Positioned(
                                        left: AppSpacing.gutterMd,
                                        right: AppSpacing.gutterMd,
                                        bottom: AppSpacing.gutterMd,
                                        child: Container(
                                          padding: const EdgeInsets.all(
                                            AppSpacing.gutterMd,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.navyDeep
                                                .withValues(alpha: 0.86),
                                            borderRadius: BorderRadius.circular(
                                              AppRadii.lg,
                                            ),
                                            border: Border.all(
                                              color: AppColors.electricTeal
                                                  .withValues(alpha: 0.30),
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              const Icon(
                                                Icons.check_circle_rounded,
                                                color: AppColors.turquoise,
                                                size: 20,
                                              ),
                                              const SizedBox(
                                                width: AppSpacing.gutterSm,
                                              ),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      l10n.preflightPassed,
                                                      style: textTheme
                                                          .labelMedium
                                                          ?.copyWith(
                                                            color: AppColors
                                                                .onPrimary,
                                                          ),
                                                    ),
                                                    Text(
                                                      l10n.detectsVisibleConditions,
                                                      style: AppTheme.monoSm(
                                                        color: AppColors
                                                            .onPrimaryContainer,
                                                      ),
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              if (_imageDimensions != null)
                                                Text(
                                                  _imageDimensions!,
                                                  style: AppTheme.monoSm(
                                                    color: AppColors
                                                        .electricTeal,
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.gutterMd),
                            InkWell(
                              onTap: _editLocation,
                              borderRadius: BorderRadius.circular(AppRadii.sm),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 4,
                                  horizontal: 4,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Flexible(
                                            child: Text(
                                              _wallLocation,
                                              style: textTheme.titleMedium
                                                  ?.copyWith(
                                                    color: AppColors.onPrimary,
                                                  ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          const Icon(
                                            Icons.edit_rounded,
                                            size: 16,
                                            color: AppColors.electricTeal,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      widget.args.imagePath == null
                                          ? l10n.sampleReady
                                          : l10n.readyForAi,
                                      style: AppTheme.monoSm(
                                        color: AppColors.electricTeal,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Touch-Friendly Dual Action Bar
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => Navigator.of(context).pop(),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: AppColors.navySurface,
                              foregroundColor: AppColors.onPrimary,
                              side: const BorderSide(
                                color: AppColors.navyElevated,
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: AppSpacing.gutterLg,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppRadii.lg,
                                ),
                              ),
                            ),
                            icon: const Icon(Icons.refresh_rounded, size: 20),
                            label: Text(
                              l10n.retake,
                              style: textTheme.labelLarge?.copyWith(
                                color: AppColors.onPrimary,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.gutterMd),
                        Expanded(
                          flex: 2,
                          child: TurquoiseCtaButton(
                            label: l10n.analyzeWall,
                            icon: Icons.auto_awesome_rounded,
                            onPressed: () async {
                              final canScan =
                                  await DeviceScanLimitService().canScan();
                              if (!context.mounted) return;
                              if (!canScan) {
                                await showDialog<void>(
                                  context: context,
                                  builder: (ctx) => AlertDialog(
                                    backgroundColor: AppColors.navySurface,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        AppRadii.xl,
                                      ),
                                      side: BorderSide(
                                        color: AppColors.electricTeal
                                            .withValues(alpha: 0.35),
                                      ),
                                    ),
                                    icon: const Icon(
                                      Icons.hourglass_empty_rounded,
                                      color: AppColors.electricTeal,
                                      size: 36,
                                    ),
                                    title: Text(
                                      ctx.l10n.dailyLimitReachedTitle,
                                      style: Theme.of(ctx)
                                          .textTheme
                                          .headlineMedium
                                          ?.copyWith(
                                            color: AppColors.onPrimary,
                                          ),
                                      textAlign: TextAlign.center,
                                    ),
                                    content: Text(
                                      ctx.l10n.dailyLimitReachedBody,
                                      style: Theme.of(ctx)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color:
                                                AppColors.onPrimaryContainer,
                                          ),
                                      textAlign: TextAlign.center,
                                    ),
                                    actionsAlignment: MainAxisAlignment.center,
                                    actions: [
                                      TurquoiseCtaButton(
                                        label: ctx.l10n.ok,
                                        onPressed: () =>
                                            Navigator.of(ctx).pop(),
                                      ),
                                    ],
                                  ),
                                );
                                return;
                              }
                              Navigator.of(context).pushReplacementNamed(
                                AppRoutes.aiAnalysis,
                                arguments: widget.args.copyWith(
                                  wallLocation: _wallLocation,
                                  rotationTurns: state.rotationTurns,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _PreviewCircleButton extends StatelessWidget {
  const _PreviewCircleButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.navySurface,
          border: Border.all(color: AppColors.navyElevated),
        ),
        child: Icon(icon, color: AppColors.onPrimary, size: 22),
      ),
    );
  }
}
