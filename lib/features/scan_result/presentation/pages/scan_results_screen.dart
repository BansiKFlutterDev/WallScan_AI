import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/localization/app_localizations.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/annotated_wall_image.dart';
import '../../../../core/widgets/blueprint_grid_painter.dart';
import '../../data/repositories/isar_scan_repository.dart';
import '../../domain/entities/wall_issue.dart';
import '../../domain/entities/wall_scan.dart';
import '../bloc/scan_result_cubit.dart';

/// Scan Results Screen matching Stitch `ScanResults.html`,
/// rendering detection bounding boxes, local persistence, and PDF export.
class ScanResultsScreen extends StatelessWidget {
  const ScanResultsScreen({super.key, this.scan});

  final WallScan? scan;

  @override
  Widget build(BuildContext context) {
    if (scan == null) {
      return Scaffold(
        backgroundColor: context.scaffoldBg,
        appBar: AppBar(title: Text(context.l10n.scanResultsTitle)),
        body: Center(child: Text(context.l10n.noScanData)),
      );
    }

    return BlocProvider(
      create: (_) => ScanResultCubit(
        initialScan: scan!,
        scanRepository: IsarScanRepository(),
      ),
      child: const _ScanResultsView(),
    );
  }
}

class _ScanResultsView extends StatelessWidget {
  const _ScanResultsView();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return BlocConsumer<ScanResultCubit, ScanResultState>(
      listener: (context, state) {
        if (state.feedbackMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.feedbackMessage!),
              behavior: SnackBarBehavior.floating,
            ),
          );
          context.read<ScanResultCubit>().clearMessages();
        } else if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
              backgroundColor: AppColors.error,
              behavior: SnackBarBehavior.floating,
            ),
          );
          context.read<ScanResultCubit>().clearMessages();
        }
      },
      builder: (context, state) {
        final scan = state.scan;

        return Scaffold(
          backgroundColor: context.scaffoldBg,
          bottomNavigationBar: SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.pageMargin,
                vertical: AppSpacing.gutterMd,
              ),
              decoration: BoxDecoration(
                color: context.scaffoldBg,
                border: Border(
                  top: BorderSide(color: context.softBorder),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: scan.isSaved || state.isSaving
                          ? null
                          : () => context.read<ScanResultCubit>().saveScan(),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: scan.isSaved
                            ? (context.isDarkTheme
                                  ? AppColors.success.withValues(alpha: 0.18)
                                  : AppColors.successContainer)
                            : context.cardBg,
                        foregroundColor: scan.isSaved
                            ? (context.isDarkTheme
                                  ? AppColors.electricTeal
                                  : AppColors.onSuccessContainer)
                            : context.primaryInk,
                        disabledBackgroundColor: scan.isSaved
                            ? (context.isDarkTheme
                                  ? AppColors.success.withValues(alpha: 0.18)
                                  : AppColors.successContainer)
                            : context.cardBg,
                        disabledForegroundColor: scan.isSaved
                            ? (context.isDarkTheme
                                  ? AppColors.electricTeal
                                  : AppColors.onSuccessContainer)
                            : context.mutedInk,
                        side: BorderSide(
                          color: scan.isSaved
                              ? AppColors.success
                              : context.softBorder,
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.gutterLg,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadii.md),
                        ),
                      ),
                      icon: state.isSaving
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Icon(
                              scan.isSaved
                                  ? Icons.check_circle_rounded
                                  : Icons.bookmark_add_outlined,
                              size: 20,
                            ),
                      label: Text(
                        scan.isSaved ? l10n.saved : l10n.saveScan,
                        style: textTheme.labelLarge?.copyWith(
                          color: scan.isSaved
                              ? (context.isDarkTheme
                                    ? AppColors.electricTeal
                                    : AppColors.onSuccessContainer)
                              : context.primaryInk,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: state.isExportingPdf
                          ? null
                          : () => context
                                .read<ScanResultCubit>()
                                .exportAndSharePdf(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.onPrimary,
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.gutterLg,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadii.md),
                        ),
                      ),
                      icon: state.isExportingPdf
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.electricTeal,
                              ),
                            )
                          : const Icon(
                              Icons.description_rounded,
                              color: AppColors.electricTeal,
                              size: 20,
                            ),
                      label: Text(
                        state.isExportingPdf
                            ? l10n.generating
                            : l10n.exportPdfReport,
                        style: textTheme.labelLarge?.copyWith(
                          color: AppColors.onPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          body: SafeArea(
            bottom: false,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageMargin,
                AppSpacing.gutterMd,
                AppSpacing.pageMargin,
                AppSpacing.gutterXl,
              ),
              children: [
                // Top Contextual Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _CircleIconBtn(
                      icon: Icons.arrow_back_rounded,
                      bgColor: context.chipBg,
                      iconColor: context.primaryInk,
                      borderColor: context.softBorder,
                      onTap: () => Navigator.of(context).pop(),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.gutterSm,
                        ),
                        child: Column(
                          children: [
                            Text(
                              '${scan.roomName} · ${scan.wallLabel.split(' ').first}',
                              style: textTheme.headlineMedium,
                              textAlign: TextAlign.center,
                            ),
                            Text(
                              '${scan.scanCode} · ${scan.timestampLabel}',
                              style: AppTheme.monoSm(color: context.mutedInk),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                    _CircleIconBtn(
                      icon: Icons.picture_as_pdf_rounded,
                      bgColor: AppColors.primary,
                      iconColor: AppColors.electricTeal,
                      onTap: state.isExportingPdf
                          ? () {}
                          : () => context
                                .read<ScanResultCubit>()
                                .exportAndSharePdf(),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterLg),

                // Visual Centerpiece: Annotated Wall Inspection Image with Real Bounding Boxes
                Container(
                  height: 360,
                  decoration: BoxDecoration(
                    color: AppColors.navyDeep,
                    borderRadius: BorderRadius.circular(AppRadii.xxl),
                    border: Border.all(color: AppColors.navyElevated),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.30),
                        blurRadius: 32,
                        offset: const Offset(0, 14),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadii.xxl),
                    child: AnnotatedWallImage(
                      imagePath: scan.imagePath,
                      issues: scan.issues,
                      showMarkers: true,
                      onMarkerTap: (issue) =>
                          _openIssueDetails(context, issue, scan),
                      bottomOverlay: Positioned(
                        bottom: AppSpacing.gutterMd,
                        left: AppSpacing.gutterMd,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.gutterMd,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.navyDeep.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(AppRadii.full),
                            border: Border.all(
                              color: AppColors.electricTeal.withValues(
                                alpha: 0.30,
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.layers_rounded,
                                color: AppColors.electricTeal,
                                size: 16,
                              ),
                              const SizedBox(width: AppSpacing.gutterSm),
                              Text(
                                l10n.detectedAreasCount(scan.issues.length),
                                style: AppTheme.monoSm(
                                  color: AppColors.onPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterXl),

                // Condition Summary Card
                Container(
                  padding: const EdgeInsets.all(AppSpacing.gutterXl),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadii.xxl),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.navyDeep,
                        AppColors.primary,
                        AppColors.navySurface,
                      ],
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
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            width: 64,
                            height: 64,
                            child: CustomPaint(
                              painter: _ScoreRingPainter(
                                score: scan.conditionScore / 100.0,
                              ),
                              child: Center(
                                child: Text(
                                  '${scan.conditionScore}',
                                  style: textTheme.titleLarge?.copyWith(
                                    color: AppColors.onPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.gutterMd),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.visualConditionAssessment,
                                  style: textTheme.labelSmall?.copyWith(
                                    color: AppColors.electricTeal,
                                  ),
                                ),
                                Text(
                                  scan.issues.isEmpty
                                      ? l10n.noDefectsDetected
                                      : (scan.condition ==
                                                ScanCondition.attentionNeeded
                                            ? l10n.attentionRecommended
                                            : l10n.monitorSurface),
                                  style: textTheme.headlineMedium?.copyWith(
                                    color: AppColors.onPrimary,
                                  ),
                                ),
                                Text(
                                  scan.issues.isEmpty
                                      ? l10n.aiAnalysisZeroIssues
                                      : l10n.analysisConfidenceCount(
                                          scan.confidence,
                                          scan.issues.length,
                                        ),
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
                      Container(
                        padding: const EdgeInsets.only(
                          top: AppSpacing.gutterMd,
                        ),
                        decoration: const BoxDecoration(
                          border: Border(
                            top: BorderSide(color: AppColors.navyElevated),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: _SummaryMetric(
                                label: l10n.metricHigh,
                                value: '${scan.highCount}',
                                valueColor: AppColors.onPrimary,
                              ),
                            ),
                            Expanded(
                              child: _SummaryMetric(
                                label: l10n.metricModerate,
                                value: '${scan.moderateCount}',
                                valueColor: AppColors.onPrimary,
                              ),
                            ),
                            Expanded(
                              child: _SummaryMetric(
                                label: l10n.metricAreas,
                                value: '${scan.issues.length}',
                                valueColor: AppColors.electricTeal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterLg),

                // Honest AI Safety & Limitations Notice
                Container(
                  padding: const EdgeInsets.all(AppSpacing.gutterMd),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryContainer,
                    borderRadius: BorderRadius.circular(AppRadii.lg),
                    border: Border.all(
                      color: AppColors.secondary.withValues(alpha: 0.28),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.info_outline_rounded,
                        size: 18,
                        color: AppColors.onSecondaryContainer,
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      Expanded(
                        child: Text(
                          l10n.safetyDisclaimer,
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.onSecondaryContainer,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterXl),

                // Detected Issues Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l10n.detectedIssues, style: textTheme.headlineMedium),
                    Text(
                      l10n.foundCount(scan.issues.length),
                      style: AppTheme.monoSm(),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterMd),

                if (scan.issues.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.gutterXl),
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
                              Icons.search_off_rounded,
                              color: AppColors.secondary,
                              size: 26,
                            ),
                            const SizedBox(width: AppSpacing.gutterMd),
                            Expanded(
                              child: Text(
                                l10n.noVisibleDefectsTitle,
                                style: textTheme.titleLarge,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.gutterSm),
                        Text(
                          l10n.noVisibleDefectsBody,
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  )
                else
                  ...scan.issues.map(
                    (issue) => Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppSpacing.gutterMd,
                      ),
                      child: _IssueCard(
                        issue: issue,
                        onTap: () => _openIssueDetails(context, issue, scan),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Color _colorForSeverity(IssueSeverity severity) {
    switch (severity) {
      case IssueSeverity.high:
        return AppColors.error;
      case IssueSeverity.moderate:
        return AppColors.warning;
      case IssueSeverity.low:
        return AppColors.secondary;
    }
  }

  void _openIssueDetails(BuildContext context, WallIssue issue, WallScan scan) {
    Navigator.of(context).pushNamed(
      AppRoutes.scanDetails,
      arguments: (
        issue: issue,
        scan: scan,
        cubit: context.read<ScanResultCubit>(),
      ),
    );
  }
}

class _CircleIconBtn extends StatelessWidget {
  const _CircleIconBtn({
    required this.icon,
    required this.bgColor,
    required this.iconColor,
    this.borderColor,
    required this.onTap,
  });

  final IconData icon;
  final Color bgColor;
  final Color iconColor;
  final Color? borderColor;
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
          color: bgColor,
          border: borderColor != null ? Border.all(color: borderColor!) : null,
        ),
        child: Icon(icon, color: iconColor, size: 22),
      ),
    );
  }
}

class _MarkerPill extends StatelessWidget {
  const _MarkerPill({
    required this.issue,
    required this.borderColor,
    required this.badgeColor,
    required this.badgeTextColor,
    required this.onTap,
  });

  final WallIssue issue;
  final Color borderColor;
  final Color badgeColor;
  final Color badgeTextColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(4, 4, 10, 4),
        decoration: BoxDecoration(
          color: AppColors.navyDeep.withValues(alpha: 0.88),
          borderRadius: BorderRadius.circular(AppRadii.full),
          border: Border.all(color: borderColor.withValues(alpha: 0.90)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: badgeColor,
              ),
              child: Center(
                child: Text(
                  '${issue.markerNumber}',
                  style: AppTheme.monoSm(color: badgeTextColor),
                ),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              '${issue.shortLabel} ${issue.confidence.round()}%',
              style: textTheme.labelSmall?.copyWith(color: AppColors.onPrimary),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({
    required this.label,
    required this.value,
    required this.valueColor,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Text(
          label,
          style: AppTheme.monoSm(color: AppColors.onPrimaryContainer),
        ),
        const SizedBox(height: 2),
        Text(value, style: textTheme.titleLarge?.copyWith(color: valueColor)),
      ],
    );
  }
}

class _IssueCard extends StatelessWidget {
  const _IssueCard({required this.issue, required this.onTap});

  final WallIssue issue;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final isHigh = issue.severity == IssueSeverity.high;

    return Material(
      color: context.cardBg,
      borderRadius: BorderRadius.circular(AppRadii.xxl),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.xxl),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.gutterLg),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.xxl),
            border: Border.all(color: context.cardBorder),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.06),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: isHigh
                          ? AppColors.errorContainer
                          : AppColors.warningContainer,
                      borderRadius: BorderRadius.circular(AppRadii.md),
                    ),
                    child: Icon(
                      issue.type == IssueType.peelingPaint
                          ? Icons.layers_clear_rounded
                          : issue.type == IssueType.corrosion
                          ? Icons.grain_rounded
                          : issue.type == IssueType.dampness
                          ? Icons.water_drop_rounded
                          : issue.type == IssueType.mold
                          ? Icons.blur_on_rounded
                          : Icons.broken_image_rounded,
                      color: isHigh
                          ? AppColors.onErrorContainer
                          : AppColors.onWarningContainer,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Expanded(
                    child: Text(
                      '#${issue.markerNumber} ${issue.title}',
                      style: textTheme.titleLarge,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.gutterMd,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: issue.isResolved
                          ? AppColors.successContainer
                          : isHigh
                          ? AppColors.errorContainer
                          : AppColors.warningContainer,
                      borderRadius: BorderRadius.circular(AppRadii.full),
                    ),
                    child: Text(
                      issue.isResolved
                          ? l10n.resolved
                          : isHigh
                          ? l10n.severityHigh
                          : (issue.severity == IssueSeverity.moderate
                                ? l10n.severityModerate
                                : l10n.severityLow),
                      style: textTheme.labelSmall?.copyWith(
                        color: issue.isResolved
                            ? AppColors.onSuccessContainer
                            : isHigh
                            ? AppColors.onErrorContainer
                            : AppColors.onWarningContainer,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Text(issue.summary, style: textTheme.bodyMedium),
              const SizedBox(height: AppSpacing.gutterMd),
              Container(
                padding: const EdgeInsets.only(top: AppSpacing.gutterSm),
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: AppColors.surfaceContainerLow),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.analysisConfidencePct(issue.confidence),
                      style: AppTheme.monoSm(color: AppColors.secondary),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          l10n.inspect,
                          style: textTheme.labelMedium?.copyWith(
                            color: context.primaryInk,
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          size: 18,
                          color: context.primaryInk,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RealDetectionBoxesPainter extends CustomPainter {
  const _RealDetectionBoxesPainter({required this.issues});

  final List<WallIssue> issues;

  @override
  void paint(Canvas canvas, Size size) {
    for (final issue in issues) {
      if (!issue.hasBoundingBox) continue;
      final rect = Rect.fromLTRB(
        issue.bboxLeft! * size.width,
        issue.bboxTop! * size.height,
        issue.bboxRight! * size.width,
        issue.bboxBottom! * size.height,
      );
      final color = issue.severity == IssueSeverity.high
          ? AppColors.error
          : (issue.severity == IssueSeverity.moderate
                ? AppColors.electricTeal
                : AppColors.turquoise);

      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(8)),
        Paint()..color = color.withValues(alpha: 0.12),
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(8)),
        Paint()
          ..color = color
          ..strokeWidth = 2.2
          ..style = PaintingStyle.stroke,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RealDetectionBoxesPainter oldDelegate) =>
      oldDelegate.issues != issues;
}

class _ScoreRingPainter extends CustomPainter {
  const _ScoreRingPainter({required this.score});

  final double score;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - 4;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = AppColors.navyElevated
        ..strokeWidth = 6
        ..style = PaintingStyle.stroke,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * score.clamp(0.0, 1.0),
      false,
      Paint()
        ..color = AppColors.electricTeal
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _ScoreRingPainter oldDelegate) =>
      oldDelegate.score != score;
}
