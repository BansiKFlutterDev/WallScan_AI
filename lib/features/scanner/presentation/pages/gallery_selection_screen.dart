import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/localization/app_localizations.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/turquoise_cta_button.dart';
import '../bloc/scanner_cubit.dart';

/// Gallery Image Selection Screen aligned with the WallScan AI Stitch system.
class GallerySelectionScreen extends StatelessWidget {
  const GallerySelectionScreen({super.key, this.scanMode = 'Standard AI'});

  final String scanMode;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ScannerCubit()..setMode(scanMode),
      child: const _GallerySelectionView(),
    );
  }
}

class _GallerySelectionView extends StatelessWidget {
  const _GallerySelectionView();

  Future<void> _pickFromGallery(BuildContext context, String mode) async {
    final cubit = context.read<ScannerCubit>();
    final path = await cubit.pickImage(ImageSource.gallery);
    if (!context.mounted || path == null) return;

    Navigator.of(context).pushNamed(
      AppRoutes.imagePreview,
      arguments: ScannerPreviewArgs(
        imagePath: path,
        wallLocation: 'Wall Surface · Gallery',
        scanMode: mode,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return BlocConsumer<ScannerCubit, ScannerState>(
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
              behavior: SnackBarBehavior.floating,
            ),
          );
          context.read<ScannerCubit>().clearError();
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: context.scaffoldBg,
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageMargin,
                AppSpacing.gutterLg,
                AppSpacing.pageMargin,
                AppSpacing.gutterXl,
              ),
              children: [
                // Header
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: context.chipBg,
                          border: Border.all(color: context.softBorder),
                        ),
                        child: Icon(
                          Icons.arrow_back_rounded,
                          color: context.primaryInk,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterMd),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.gallerySelectionTitle,
                            style: textTheme.headlineMedium,
                          ),
                          Text(
                            l10n.gallerySelectionSubtitle,
                            style: textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterXl),

                // Device Gallery Picker Hero Card
                Container(
                  padding: const EdgeInsets.all(AppSpacing.gutterXl),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadii.xxl),
                    gradient: const LinearGradient(
                      colors: [AppColors.navyDeep, AppColors.primary],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.28),
                        blurRadius: 28,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: AppColors.electricTeal.withValues(
                                alpha: 0.16,
                              ),
                              borderRadius: BorderRadius.circular(AppRadii.md),
                            ),
                            child: const Icon(
                              Icons.add_photo_alternate_rounded,
                              color: AppColors.electricTeal,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.gutterMd),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.devicePhotoLibrary,
                                  style: textTheme.titleLarge?.copyWith(
                                    color: AppColors.onPrimary,
                                  ),
                                ),
                                Text(
                                  l10n.galleryOfflineTag,
                                  style: AppTheme.monoSm(
                                    color: AppColors.onPrimaryContainer,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.gutterLg),
                      TurquoiseCtaButton(
                        label: l10n.chooseFromGallery,
                        icon: Icons.photo_library_rounded,
                        isLoading: state.isCapturing,
                        onPressed: () =>
                            _pickFromGallery(context, state.selectedMode),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterXl),

                // Supported Classes & Capture Guidance Card
                Container(
                  padding: const EdgeInsets.all(AppSpacing.gutterLg),
                  decoration: BoxDecoration(
                    color: context.cardBg,
                    borderRadius: BorderRadius.circular(AppRadii.xxl),
                    border: Border.all(color: context.cardBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.offline_bolt_rounded,
                            color: AppColors.secondary,
                            size: 22,
                          ),
                          const SizedBox(width: AppSpacing.gutterSm),
                          Text(
                            l10n.aiCapabilitiesTitle,
                            style: textTheme.titleLarge,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                      Text(
                        l10n.detectsVisibleConditions,
                        style: textTheme.bodyMedium,
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                      _CapabilityRow(
                        icon: Icons.check_circle_outline_rounded,
                        color: AppColors.success,
                        text: l10n.capCrack,
                      ),
                      _CapabilityRow(
                        icon: Icons.check_circle_outline_rounded,
                        color: AppColors.success,
                        text: l10n.capSpalling,
                      ),
                      _CapabilityRow(
                        icon: Icons.check_circle_outline_rounded,
                        color: AppColors.success,
                        text: l10n.capCorrosion,
                      ),
                      _CapabilityRow(
                        icon: Icons.check_circle_outline_rounded,
                        color: AppColors.success,
                        text: l10n.capDampness,
                      ),
                      _CapabilityRow(
                        icon: Icons.check_circle_outline_rounded,
                        color: AppColors.success,
                        text: l10n.capMold,
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CapabilityRow extends StatelessWidget {
  const _CapabilityRow({
    required this.icon,
    required this.color,
    required this.text,
  });

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.gutterXs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: AppSpacing.gutterSm),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}
