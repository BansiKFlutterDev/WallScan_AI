import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/localization/app_localizations.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/blueprint_grid_painter.dart';
import '../../../../core/widgets/floating_bottom_nav.dart';
import '../../../../core/widgets/turquoise_cta_button.dart';
import '../../../scan_result/data/repositories/isar_scan_repository.dart';
import '../../../scan_result/domain/entities/wall_scan.dart';
import '../bloc/scan_history_cubit.dart';

class ScanHistoryScreen extends StatelessWidget {
  const ScanHistoryScreen({super.key, this.showBottomNav = true});

  final bool showBottomNav;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          ScanHistoryCubit(scanRepository: IsarScanRepository())
            ..startWatching(),
      child: _ScanHistoryView(showBottomNav: showBottomNav),
    );
  }
}

class _ScanHistoryView extends StatelessWidget {
  const _ScanHistoryView({required this.showBottomNav});

  final bool showBottomNav;

  Future<void> _confirmDelete(BuildContext context, WallScan scan) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteInspectionTitle),
        content: Text(
          l10n.deleteInspectionBody(scan.roomName, scan.wallLabel),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await context.read<ScanHistoryCubit>().deleteScan(scan.id);
    }
  }

  Future<void> _confirmClearAll(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteAllHistoryTitle),
        content: Text(l10n.deleteAllHistoryBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: Text(l10n.deleteAll),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await context.read<ScanHistoryCubit>().clearAllScans();
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: context.scaffoldBg,
      extendBody: true,
      bottomNavigationBar: showBottomNav
          ? const FloatingBottomNav(activeTab: NavTab.history)
          : null,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<ScanHistoryCubit, ScanHistoryState>(
          builder: (context, state) {
            if (state is ScanHistoryLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.secondary),
              );
            }
            if (state is ScanHistoryError) {
              return Center(child: Text(state.message));
            }

            final loaded = state as ScanHistoryLoaded;
            final scans = loaded.filteredScans;

            if (scans.isEmpty) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.pageMargin,
                      AppSpacing.gutterLg,
                      AppSpacing.pageMargin,
                      0,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.scanHistoryTitle,
                                style: textTheme.displayLarge,
                              ),
                              Text(
                                l10n.savedLocalInspections(
                                  loaded.allScans.length,
                                ),
                                style: textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 110),
                        child: _HistoryEmptyState(
                          hasSavedScans: loaded.allScans.isNotEmpty,
                          onStartScan: () => Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pushNamed(AppRoutes.cameraScanner),
                          onShowAll: () {
                            context
                                .read<ScanHistoryCubit>()
                                .setSearchQuery('');
                            context.read<ScanHistoryCubit>().setFilter(
                              HistoryFilter.all,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }

            return ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageMargin,
                AppSpacing.gutterLg,
                AppSpacing.pageMargin,
                120,
              ),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          
                          Text(l10n.scanHistoryTitle, style: textTheme.displayLarge),
                          Text(
                            l10n.savedLocalInspections(loaded.allScans.length),
                            style: textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    if (loaded.allScans.isNotEmpty)
                      Row(
                        children: [
                          if (loaded.allScans.isNotEmpty) ...[
                          GestureDetector(
                            onTap: () => _confirmClearAll(context),
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: context.chipBg,
                                border: Border.all(
                                  color: context.softBorder,
                                ),
                              ),
                              child: const Icon(
                                Icons.delete_sweep_outlined,
                                color: AppColors.error,
                                size: 20,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.gutterSm),
                        ],
                        GestureDetector(
                          onTap: () => context
                              .read<ScanHistoryCubit>()
                              .toggleSortOrder(),
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: context.chipBg,
                              border: Border.all(
                                color: context.softBorder,
                              ),
                            ),
                            child: Icon(
                              loaded.newestFirst
                                  ? Icons.south_rounded
                                  : Icons.north_rounded,
                              color: context.primaryInk,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                if (loaded.allScans.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.gutterLg),
                  TextField(
                  onChanged: (value) =>
                      context.read<ScanHistoryCubit>().setSearchQuery(value),
                  decoration: InputDecoration(
                    hintText: l10n.searchHistoryHint,
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: context.mutedInk,
                    ),
                    filled: true,
                    fillColor: context.cardBg,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.gutterLg,
                      vertical: AppSpacing.gutterMd,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppRadii.full),
                      borderSide: BorderSide(
                        color: context.softBorder,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppRadii.full),
                      borderSide: BorderSide(
                        color: context.softBorder,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterMd),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterChip(
                        label: l10n.filterAll(loaded.allScans.length),
                        selected: loaded.filter == HistoryFilter.all,
                        onTap: () => context.read<ScanHistoryCubit>().setFilter(
                          HistoryFilter.all,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      _FilterChip(
                        label: l10n.filterAction(loaded.actionCount),
                        selected: loaded.filter == HistoryFilter.actionNeeded,
                        onTap: () => context.read<ScanHistoryCubit>().setFilter(
                          HistoryFilter.actionNeeded,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      _FilterChip(
                        label: l10n.cracks,
                        selected: loaded.filter == HistoryFilter.cracks,
                        onTap: () => context.read<ScanHistoryCubit>().setFilter(
                          HistoryFilter.cracks,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      _FilterChip(
                        label: l10n.spalling,
                        selected: loaded.filter == HistoryFilter.spalling,
                        onTap: () => context.read<ScanHistoryCubit>().setFilter(
                          HistoryFilter.spalling,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      _FilterChip(
                        label: l10n.corrosion,
                        selected: loaded.filter == HistoryFilter.corrosion,
                        onTap: () => context.read<ScanHistoryCubit>().setFilter(
                          HistoryFilter.corrosion,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      _FilterChip(
                        label: l10n.dampness,
                        selected: loaded.filter == HistoryFilter.dampness,
                        onTap: () => context.read<ScanHistoryCubit>().setFilter(
                          HistoryFilter.dampness,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      _FilterChip(
                        label: l10n.mold,
                        selected: loaded.filter == HistoryFilter.mold,
                        onTap: () => context.read<ScanHistoryCubit>().setFilter(
                          HistoryFilter.mold,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      _FilterChip(
                        label: l10n.filterNoDetection(loaded.clearCount),
                        selected: loaded.filter == HistoryFilter.clear,
                        onTap: () => context.read<ScanHistoryCubit>().setFilter(
                          HistoryFilter.clear,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterLg),
                ],

                ...scans.map(
                    (scan) => Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppSpacing.gutterMd,
                      ),
                      child: _HistoryCard(
                        scan: scan,
                        onTap: () => Navigator.of(
                          context,
                          rootNavigator: true,
                        ).pushNamed(AppRoutes.scanResults, arguments: scan),
                        onDelete: () => _confirmDelete(context, scan),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.gutterLg,
          vertical: AppSpacing.gutterSm,
        ),
        decoration: BoxDecoration(
          color: selected
              ? (context.isDarkTheme
                    ? AppColors.electricTeal
                    : AppColors.primary)
              : context.chipBg,
          borderRadius: BorderRadius.circular(AppRadii.full),
          border: selected ? null : Border.all(color: context.softBorder),
        ),
        child: Text(
          label,
          style: textTheme.labelMedium?.copyWith(
            color: selected
                ? (context.isDarkTheme
                      ? AppColors.onElectricTeal
                      : AppColors.onPrimary)
                : context.mutedInk,
          ),
        ),
      ),
    );
  }
}

class _HistoryEmptyState extends StatelessWidget {
  const _HistoryEmptyState({
    required this.hasSavedScans,
    required this.onStartScan,
    required this.onShowAll,
  });

  final bool hasSavedScans;
  final VoidCallback onStartScan;
  final VoidCallback onShowAll;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return Container(
      constraints: const BoxConstraints(maxWidth: 420),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterLg,
        vertical: AppSpacing.gutterXl,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.chipBg,
              border: Border.all(color: context.softBorder),
            ),
            child: const Icon(
              Icons.history_toggle_off_rounded,
              size: 40,
              color: AppColors.secondary,
            ),
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          Text(
            hasSavedScans
                ? l10n.noMatchingScansTitle
                : l10n.noSavedInspectionsTitle,
            textAlign: TextAlign.center,
            style: textTheme.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.gutterSm),
          Text(
            hasSavedScans
                ? l10n.noMatchingScansBody
                : l10n.noSavedInspectionsBody,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          if (hasSavedScans)
            TurquoiseCtaButton(
              label: l10n.seeAll,
              icon: Icons.filter_alt_off_outlined,
              onPressed: onShowAll,
            )
          else
            TurquoiseCtaButton(
              label: l10n.startNewScan,
              icon: Icons.photo_camera_rounded,
              onPressed: onStartScan,
            ),
        ],
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({
    required this.scan,
    required this.onTap,
    required this.onDelete,
  });

  final WallScan scan;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final Color badgeBg;
    final Color badgeFg;
    switch (scan.condition) {
      case ScanCondition.attentionNeeded:
        badgeBg = AppColors.errorContainer;
        badgeFg = AppColors.onErrorContainer;
      case ScanCondition.monitor:
        badgeBg = AppColors.warningContainer;
        badgeFg = AppColors.onWarningContainer;
      case ScanCondition.clear:
        badgeBg = AppColors.successContainer;
        badgeFg = AppColors.onSuccessContainer;
    }

    return Material(
      color: context.cardBg,
      borderRadius: BorderRadius.circular(AppRadii.xxl),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.xxl),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.gutterMd),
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
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadii.lg),
                child: SizedBox(
                  width: 88,
                  height: 88,
                  child: WallImageView(
                    imagePath: scan.imagePath,
                    sampleVariant: scan.sampleVariant,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.gutterMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            scan.roomName,
                            style: textTheme.titleLarge,
                            maxLines: 2,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.gutterXs),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.gutterSm,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: badgeBg,
                            borderRadius: BorderRadius.circular(AppRadii.full),
                          ),
                          child: Text(
                            context.l10n.localizeBadgeText(scan.badgeText),
                            style: textTheme.labelSmall?.copyWith(
                              color: badgeFg,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: onDelete,
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            size: 20,
                            color: AppColors.onSurfaceVariant,
                          ),
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 28,
                            minHeight: 28,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '${scan.wallLabel} · ${scan.summaryText}',
                      style: textTheme.bodyMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.gutterXs),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(scan.timestampLabel, style: AppTheme.monoSm()),
                        Text(
                          context.l10n.scoreLabel(scan.conditionScore),
                          style: AppTheme.monoSm(
                            color: scan.condition == ScanCondition.clear
                                ? AppColors.success
                                : AppColors.secondary,
                          ),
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
