import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/localization/app_localizations.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/blueprint_grid_painter.dart';
import '../../../../core/widgets/turquoise_cta_button.dart';
import '../../../scanner/presentation/bloc/scanner_cubit.dart';
import '../bloc/analysis_cubit.dart';

/// AI Analysis Loading Screen matching Stitch `AiAnalysisLoading.html`
/// using genuine on-device wall analysis progress.
class AiAnalysisLoadingScreen extends StatefulWidget {
  const AiAnalysisLoadingScreen({super.key, required this.args});

  final ScannerPreviewArgs args;

  @override
  State<AiAnalysisLoadingScreen> createState() =>
      _AiAnalysisLoadingScreenState();
}

class _AiAnalysisLoadingScreenState extends State<AiAnalysisLoadingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _laserController;

  @override
  void initState() {
    super.initState();
    _laserController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _laserController.dispose();
    super.dispose();
  }

  Future<void> _showStatusDialog(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String message,
  }) async {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.navySurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.xl),
          side: BorderSide(
            color: AppColors.electricTeal.withValues(alpha: 0.35),
          ),
        ),
        icon: Icon(
          icon,
          color: AppColors.electricTeal,
          size: 36,
        ),
        title: Text(
          title,
          style: textTheme.headlineMedium?.copyWith(color: AppColors.onPrimary),
          textAlign: TextAlign.center,
        ),
        content: Text(
          message,
          style: textTheme.bodyMedium?.copyWith(
            color: AppColors.onPrimaryContainer,
          ),
          textAlign: TextAlign.center,
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TurquoiseCtaButton(
            label: l10n.ok,
            onPressed: () {
              Navigator.of(dialogContext).pop();
              if (context.mounted) {
                Navigator.of(context).pop();
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return BlocProvider(
      create: (_) => AnalysisCubit()
        ..runAnalysis(
          imagePath: widget.args.imagePath,
          wallLocation: widget.args.wallLocation,
          scanMode: widget.args.scanMode,
          rotationTurns: widget.args.rotationTurns,
          languageCode: l10n.locale.languageCode,
        ),
      child: BlocConsumer<AnalysisCubit, AnalysisState>(
        listenWhen: (previous, current) =>
            (!previous.isLimitReached && current.isLimitReached) ||
            (!previous.isNoInternet && current.isNoInternet),
        listener: (context, state) {
          if (state.isLimitReached) {
            _showStatusDialog(
              context,
              icon: Icons.hourglass_empty_rounded,
              title: l10n.dailyLimitReachedTitle,
              message: l10n.dailyLimitReachedBody,
            );
          } else if (state.isNoInternet) {
            _showStatusDialog(
              context,
              icon: Icons.wifi_off_rounded,
              title: l10n.noInternetTitle,
              message: l10n.noInternetBody,
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.navyDeep,
            body: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.navyDeep,
                    AppColors.primary,
                    AppColors.navyDeep,
                  ],
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.pageMargin,
                    vertical: AppSpacing.gutterLg,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Top Neural Telemetry Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.of(context).pop(),
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.navySurface,
                                border: Border.all(
                                  color: AppColors.navyElevated,
                                ),
                              ),
                              child: const Icon(
                                Icons.close_rounded,
                                color: AppColors.onPrimary,
                                size: 22,
                              ),
                            ),
                          ),
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.gutterMd,
                                vertical: AppSpacing.gutterXs + 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.navySurface.withValues(
                                  alpha: 0.90,
                                ),
                                borderRadius: BorderRadius.circular(
                                  AppRadii.full,
                                ),
                                border: Border.all(
                                  color: AppColors.electricTeal.withValues(
                                    alpha: 0.40,
                                  ),
                                ),
                              ),
                              child: Text(
                                state.isComplete
                                    ? l10n.passComplete
                                    : (state.stage3 ==
                                              AnalysisStageStatus.active
                                          ? l10n.passAssessment
                                          : (state.stage2 ==
                                                    AnalysisStageStatus.active
                                                ? l10n.passDetection
                                                : l10n.passPreparation)),
                                style: AppTheme.monoSm(
                                  color: AppColors.electricTeal,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          const SizedBox(width: 44),
                        ],
                      ),

                      // Wall Photo with Animated Scanning Laser
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.gutterMd,
                          ),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(AppRadii.xxl),
                              border: Border.all(
                                color: AppColors.electricTeal.withValues(
                                  alpha: 0.45,
                                ),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.electricTeal.withValues(
                                    alpha: 0.22,
                                  ),
                                  blurRadius: 36,
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(AppRadii.xxl),
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  return Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      ColorFiltered(
                                        colorFilter: ColorFilter.mode(
                                          AppColors.navyDeep.withValues(
                                            alpha: 0.22,
                                          ),
                                          BlendMode.darken,
                                        ),
                                        child: RotatedBox(
                                          quarterTurns:
                                              widget.args.rotationTurns,
                                          child: WallImageView(
                                            imagePath: widget.args.imagePath,
                                          ),
                                        ),
                                      ),
                                      AnimatedBuilder(
                                        animation: _laserController,
                                        builder: (context, _) {
                                          final y =
                                              12.0 +
                                              _laserController.value *
                                                  (constraints.maxHeight - 24);
                                          return Positioned(
                                            top: y,
                                            left: 0,
                                            right: 0,
                                            child: Container(
                                              height: 2.5,
                                              decoration: BoxDecoration(
                                                gradient: const LinearGradient(
                                                  colors: [
                                                    Colors.transparent,
                                                    AppColors.electricTeal,
                                                    Colors.transparent,
                                                  ],
                                                ),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: AppColors
                                                        .electricTeal
                                                        .withValues(alpha: 0.9),
                                                    blurRadius: 16,
                                                    spreadRadius: 3,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ),

                      if (state.errorMessage != null)
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.gutterLg),
                          decoration: BoxDecoration(
                            color: AppColors.navySurface,
                            borderRadius: BorderRadius.circular(AppRadii.xl),
                            border: Border.all(color: AppColors.error),
                          ),
                          child: Column(
                            children: [
                              Text(
                                state.errorMessage!,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: AppColors.onPrimary,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.gutterMd),
                              TurquoiseCtaButton(
                                label: l10n.retryOnDeviceAnalysis,
                                onPressed: () {
                                  context.read<AnalysisCubit>().runAnalysis(
                                    imagePath: widget.args.imagePath,
                                    wallLocation: widget.args.wallLocation,
                                    scanMode: widget.args.scanMode,
                                    rotationTurns: widget.args.rotationTurns,
                                    languageCode: l10n.locale.languageCode,
                                  );
                                },
                              ),
                            ],
                          ),
                        )
                      else ...[
                        // Genuine Progress Stages Card
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.gutterLg),
                          decoration: BoxDecoration(
                            color: AppColors.navySurface.withValues(
                              alpha: 0.88,
                            ),
                            borderRadius: BorderRadius.circular(AppRadii.xxl),
                            border: Border.all(
                              color: AppColors.electricTeal.withValues(
                                alpha: 0.25,
                              ),
                            ),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          state.isComplete
                                              ? l10n.analysisComplete
                                              : l10n.analyzingSurface,
                                          style: textTheme.headlineMedium
                                              ?.copyWith(
                                                color: AppColors.onPrimary,
                                              ),
                                        ),
                                        Text(
                                          l10n.localizeAnalysisStage(
                                            state.stageLabel,
                                          ),
                                          style: textTheme.bodyMedium?.copyWith(
                                            color: AppColors.onPrimaryContainer,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    '${state.percentage}%',
                                    style: textTheme.displayLarge?.copyWith(
                                      color: AppColors.electricTeal,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.gutterMd),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(
                                  AppRadii.full,
                                ),
                                child: LinearProgressIndicator(
                                  value: state.progress,
                                  minHeight: 8,
                                  backgroundColor: AppColors.navyDeep,
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                        AppColors.electricTeal,
                                      ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.gutterMd),
                              _StageRow(
                                label: l10n.stagePreparing,
                                status: state.stage1,
                              ),
                              const SizedBox(height: AppSpacing.gutterSm),
                              _StageRow(
                                label: l10n.stageAnalyzing,
                                status: state.stage2,
                              ),
                              const SizedBox(height: AppSpacing.gutterSm),
                              _StageRow(
                                label: l10n.stageMapping,
                                status: state.stage3,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.gutterMd),
                        TurquoiseCtaButton(
                          label: l10n.viewDiagnosticResults,
                          trailingIcon: Icons.arrow_forward_rounded,
                          isLoading: !state.isComplete,
                          onPressed: state.result == null
                              ? null
                              : () {
                                  Navigator.of(context).pushReplacementNamed(
                                    AppRoutes.scanResults,
                                    arguments: state.result,
                                  );
                                },
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _StageRow extends StatelessWidget {
  const _StageRow({required this.label, required this.status});

  final String label;
  final AnalysisStageStatus status;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final IconData icon;
    final Color color;
    final String tag;

    switch (status) {
      case AnalysisStageStatus.done:
        icon = Icons.check_circle_rounded;
        color = AppColors.turquoise;
        tag = context.l10n.done;
      case AnalysisStageStatus.active:
        icon = Icons.radar_rounded;
        color = AppColors.electricTeal;
        tag = context.l10n.active;
      case AnalysisStageStatus.queued:
        icon = Icons.radio_button_unchecked_rounded;
        color = AppColors.onPrimaryContainer;
        tag = context.l10n.queued;
    }

    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: AppSpacing.gutterSm),
        Expanded(
          child: Text(
            label,
            style: textTheme.bodyMedium?.copyWith(
              color: status == AnalysisStageStatus.queued
                  ? AppColors.onPrimaryContainer
                  : AppColors.onPrimary,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Text(tag, style: AppTheme.monoSm(color: color)),
      ],
    );
  }
}
