import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/annotated_wall_image.dart';
import '../../data/repositories/isar_scan_repository.dart';
import '../../domain/entities/wall_issue.dart';
import '../../domain/entities/wall_scan.dart';
import '../bloc/scan_result_cubit.dart';

/// Scan Details (Issue Breakdown) Screen matching Stitch `IssueDetails.html`.
class ScanDetailsScreen extends StatelessWidget {
  const ScanDetailsScreen({
    super.key,
    required this.issue,
    required this.scan,
    this.cubit,
  });

  final WallIssue issue;
  final WallScan scan;
  final ScanResultCubit? cubit;

  @override
  Widget build(BuildContext context) {
    if (cubit != null) {
      return BlocProvider.value(
        value: cubit!,
        child: _ScanDetailsView(
          issueId: issue.id,
          fallbackIssue: issue,
          scan: scan,
        ),
      );
    }
    return BlocProvider(
      create: (_) => ScanResultCubit(
        initialScan: scan,
        scanRepository: IsarScanRepository(),
      ),
      child: _ScanDetailsView(
        issueId: issue.id,
        fallbackIssue: issue,
        scan: scan,
      ),
    );
  }
}

class _ScanDetailsView extends StatelessWidget {
  const _ScanDetailsView({
    required this.issueId,
    required this.fallbackIssue,
    required this.scan,
  });

  final String issueId;
  final WallIssue fallbackIssue;
  final WallScan scan;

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
        final issue = state.scan.issues.firstWhere(
          (i) => i.id == issueId,
          orElse: () => fallbackIssue,
        );
        final isHigh = issue.severity == IssueSeverity.high;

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
                      onPressed: () {
                        context.read<ScanResultCubit>().toggleIssueResolved(
                          issue.id,
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: issue.isResolved
                            ? (context.isDarkTheme
                                  ? AppColors.success.withValues(alpha: 0.18)
                                  : AppColors.successContainer)
                            : context.cardBg,
                        foregroundColor: issue.isResolved
                            ? (context.isDarkTheme
                                  ? AppColors.electricTeal
                                  : AppColors.onSuccessContainer)
                            : context.primaryInk,
                        side: BorderSide(
                          color: issue.isResolved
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
                      icon: Icon(
                        Icons.check_rounded,
                        color: issue.isResolved
                            ? (context.isDarkTheme
                                  ? AppColors.electricTeal
                                  : AppColors.onSuccessContainer)
                            : AppColors.success,
                        size: 20,
                      ),
                      label: Text(
                        issue.isResolved ? l10n.resolved : l10n.markResolved,
                        style: textTheme.labelLarge?.copyWith(
                          color: issue.isResolved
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
                              Icons.picture_as_pdf_rounded,
                              color: AppColors.electricTeal,
                              size: 20,
                            ),
                      label: Text(
                        state.isExportingPdf ? l10n.generating : l10n.exportPdf,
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
                          color: context.chipBg,
                          border: Border.all(color: context.softBorder),
                        ),
                        child: Icon(
                          Icons.arrow_back_rounded,
                          color: context.primaryInk,
                        ),
                      ),
                    ),
                    Text(l10n.issueBreakdown, style: textTheme.headlineMedium),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.gutterMd,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isHigh
                            ? AppColors.errorContainer
                            : AppColors.warningContainer,
                        borderRadius: BorderRadius.circular(AppRadii.full),
                      ),
                      child: Text(
                        isHigh
                            ? l10n.severityHigh
                            : (issue.severity == IssueSeverity.moderate
                                  ? l10n.severityModerate
                                  : l10n.severityLow),
                        style: textTheme.labelSmall?.copyWith(
                          color: isHigh
                              ? AppColors.onErrorContainer
                              : AppColors.onWarningContainer,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterLg),

                Container(
                  height: 240,
                  decoration: BoxDecoration(
                    color: AppColors.navyDeep,
                    borderRadius: BorderRadius.circular(AppRadii.xxl),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.25),
                        blurRadius: 28,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadii.xxl),
                    child: AnnotatedWallImage(
                      imagePath: scan.imagePath,
                      issues: [issue],
                      bottomOverlay: Positioned(
                        bottom: AppSpacing.gutterMd,
                        left: AppSpacing.gutterMd,
                        right: AppSpacing.gutterMd,
                        child: Container(
                          padding: const EdgeInsets.all(AppSpacing.gutterMd),
                          decoration: BoxDecoration(
                            color: AppColors.navyDeep.withValues(alpha: 0.86),
                            borderRadius: BorderRadius.circular(AppRadii.lg),
                            border: Border.all(
                              color: AppColors.electricTeal.withValues(
                                alpha: 0.30,
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  issue.title,
                                  style: textTheme.titleMedium?.copyWith(
                                    color: AppColors.onPrimary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.gutterSm),
                              Text(
                                issue.dimensions,
                                style: AppTheme.monoSm(
                                  color: AppColors.electricTeal,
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

                Row(
                  children: [
                    Expanded(
                      child: _TelemetryTile(
                        label: l10n.analysisConfidenceLabel,
                        value: '${issue.confidence}%',
                        valueColor: AppColors.secondary,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterMd),
                    Expanded(
                      child: _TelemetryTile(
                        label: l10n.substrateLayer,
                        value: issue.substrateLayer,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                Row(
                  children: [
                    Expanded(
                      child: _TelemetryTile(
                        label: l10n.orientation,
                        value: issue.orientation,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterMd),
                    Expanded(
                      child: _TelemetryTile(
                        label: l10n.actionWindow,
                        value: issue.actionWindow,
                        valueColor: AppColors.error,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterXl),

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
                            Icons.psychology_rounded,
                            color: AppColors.secondary,
                            size: 22,
                          ),
                          const SizedBox(width: AppSpacing.gutterSm),
                          Text(l10n.probableCause, style: textTheme.titleLarge),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                      Text(issue.probableCause, style: textTheme.bodyMedium),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterMd),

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
                            Icons.build_rounded,
                            color: AppColors.secondary,
                            size: 22,
                          ),
                          const SizedBox(width: AppSpacing.gutterSm),
                          Text(
                            l10n.maintenanceRecommendations,
                            style: textTheme.titleLarge,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.gutterMd),
                      ...List.generate(
                        issue.repairSteps.length,
                        (index) => Padding(
                          padding: EdgeInsets.only(
                            bottom: index == issue.repairSteps.length - 1
                                ? 0
                                : AppSpacing.gutterMd,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.primary,
                                ),
                                child: Center(
                                  child: Text(
                                    '${index + 1}',
                                    style: AppTheme.monoSm(
                                      color: AppColors.electricTeal,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.gutterMd),
                              Expanded(
                                child: Text(
                                  issue.repairSteps[index],
                                  style: textTheme.bodyMedium,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                Text(
                  l10n.safetyDisclaimer,
                  style: textTheme.bodyMedium?.copyWith(fontSize: 12.5),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TelemetryTile extends StatelessWidget {
  const _TelemetryTile({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterLg),
      decoration: BoxDecoration(
        color: context.cardBg,
        borderRadius: BorderRadius.circular(AppRadii.xxl),
        border: Border.all(color: context.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: textTheme.labelSmall),
          const SizedBox(height: 4),
          Text(
            value,
            style: textTheme.titleLarge?.copyWith(
              color: valueColor ?? context.primaryInk,
            ),
          ),
        ],
      ),
    );
  }
}
