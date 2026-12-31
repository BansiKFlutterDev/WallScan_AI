import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/localization/app_localizations.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/blueprint_grid_painter.dart';
import '../../../../core/widgets/floating_bottom_nav.dart';
import '../../../../core/widgets/turquoise_cta_button.dart';
import '../../../scan_result/data/repositories/isar_scan_repository.dart';
import '../../../scan_result/domain/entities/wall_scan.dart';
import '../bloc/home_cubit.dart';

/// Home Dashboard matching Stitch `HomeDashboard.html`, backed by Isar.
class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({
    super.key,
    this.showBottomNav = true,
    this.onOpenHistory,
  });

  final bool showBottomNav;
  final VoidCallback? onOpenHistory;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          HomeCubit(scanRepository: IsarScanRepository())..startWatching(),
      child: _HomeDashboardView(
        showBottomNav: showBottomNav,
        onOpenHistory: onOpenHistory,
      ),
    );
  }
}

class _HomeDashboardView extends StatelessWidget {
  const _HomeDashboardView({required this.showBottomNav, this.onOpenHistory});

  final bool showBottomNav;
  final VoidCallback? onOpenHistory;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: context.scaffoldBg,
      extendBody: true,
      bottomNavigationBar: showBottomNav
          ? const FloatingBottomNav(activeTab: NavTab.home)
          : null,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading || state is HomeInitial) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.secondary),
              );
            }
            if (state is HomeError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.pageMargin),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.error_outline_rounded,
                        color: AppColors.error,
                        size: 40,
                      ),
                      const SizedBox(height: AppSpacing.gutterMd),
                      Text(state.message, textAlign: TextAlign.center),
                      const SizedBox(height: AppSpacing.gutterMd),
                      NavyPrimaryButton(
                        label: l10n.retry,
                        onPressed: () =>
                            context.read<HomeCubit>().startWatching(),
                      ),
                    ],
                  ),
                ),
              );
            }

            final loaded = state as HomeLoaded;

            return RefreshIndicator(
              color: AppColors.secondary,
              onRefresh: () => context.read<HomeCubit>().refresh(),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.pageMargin,
                  AppSpacing.gutterLg,
                  AppSpacing.pageMargin,
                  120,
                ),
                children: [
                  // Welcome Header
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Row(
                            //   children: [
                            //     Container(
                            //       width: 8,
                            //       height: 8,
                            //       decoration: const BoxDecoration(
                            //         shape: BoxShape.circle,
                            //         color: AppColors.secondary,
                            //       ),
                            //     ),
                            //     const SizedBox(width: 6),
                            //     // Flexible(
                            //     //   child: Text(
                            //     //     l10n.offlineArchiveBadge,
                            //     //     style: AppTheme.monoSm(
                            //     //       color: AppColors.secondary,
                            //     //     ),
                            //     //     overflow: TextOverflow.ellipsis,
                            //     //   ),
                            //     // ),
                            //   ],
                            // ),

                            const SizedBox(height: AppSpacing.gutterXs),
                            Text(
                              l10n.welcomeInspector,
                              style: textTheme.displayLarge,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      // Quick EN / हिं Language Toggle Pill
                      BlocBuilder<LocaleCubit, LocaleState>(
                        builder: (context, localeState) {
                          return InkWell(
                            onTap: () =>
                                context.read<LocaleCubit>().toggleLanguage(),
                            borderRadius: BorderRadius.circular(AppRadii.full),
                            child: Container(
                              height: 40,
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.gutterMd,
                              ),
                              decoration: BoxDecoration(
                                color: context.chipBg,
                                borderRadius: BorderRadius.circular(
                                  AppRadii.full,
                                ),
                                border: Border.all(color: context.softBorder),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.translate_rounded,
                                    size: 16,
                                    color: context.accentColor,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    l10n.currentLanguageShort,
                                    style: AppTheme.monoSm(
                                      color: context.primaryInk,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      GestureDetector(
                        onTap: () => Navigator.of(
                          context,
                          rootNavigator: true,
                        ).pushNamed(AppRoutes.aboutPrivacy),
                        child: Stack(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.primary,
                                border: Border.all(
                                  color: AppColors.surfaceContainerLowest,
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primary.withValues(
                                      alpha: 0.16,
                                    ),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.person_rounded,
                                color: AppColors.electricTeal,
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                width: 14,
                                height: 14,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.turquoise,
                                  border: Border.all(
                                    color: AppColors.surface,
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterXl),

                  // Oversized Premium Scan Wall Hero Card
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadii.xxl),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.navyDeep,
                          AppColors.primary,
                          AppColors.navyElevated,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.36),
                          blurRadius: 36,
                          offset: const Offset(0, 16),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadii.xxl),
                      child: Stack(
                        children: [
                          const Positioned.fill(
                            child: CustomPaint(
                              painter: BlueprintGridPainter(
                                cellSize: 28,
                                opacity: 0.10,
                              ),
                            ),
                          ),
                          Positioned(
                            right: -36,
                            top: -36,
                            child: Container(
                              width: 150,
                              height: 150,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.electricTeal.withValues(
                                  alpha: 0.15,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(AppSpacing.gutterXl),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: AppSpacing.gutterMd,
                                        vertical: AppSpacing.gutterXs,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.navySurface.withValues(
                                          alpha: 0.85,
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          AppRadii.full,
                                        ),
                                        border: Border.all(
                                          color: AppColors.electricTeal
                                              .withValues(alpha: 0.35),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            width: 8,
                                            height: 8,
                                            decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: AppColors.electricTeal,
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            l10n.scannerReady,
                                            style: AppTheme.monoSm(
                                              color: AppColors.electricTeal,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Icon(
                                      Icons.qr_code_scanner_rounded,
                                      color: AppColors.electricTeal,
                                      size: 28,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: AppSpacing.gutterLg),
                                Text(
                                  l10n.heroHeadline,
                                  style: textTheme.headlineLarge?.copyWith(
                                    color: AppColors.onPrimary,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.gutterXs),
                                Text(
                                  l10n.heroSubtitle,
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: AppColors.onPrimaryContainer,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.gutterLg),
                                TurquoiseCtaButton(
                                  label: l10n.scanWallNow,
                                  icon: Icons.photo_camera_rounded,
                                  onPressed: () {
                                    Navigator.of(
                                      context,
                                      rootNavigator: true,
                                    ).pushNamed(AppRoutes.cameraScanner);
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gutterXl),

                  // Quick Inspection Shortcuts
                  Row(
                    children: [
                      Expanded(
                        child: _QuickShortcutCard(
                          icon: Icons.broken_image_rounded,
                          label: l10n.cracks,
                          iconBg: AppColors.errorContainer,
                          iconColor: AppColors.onErrorContainer,
                          onTap: () =>
                              Navigator.of(
                                context,
                                rootNavigator: true,
                              ).pushNamed(
                                AppRoutes.cameraScanner,
                                arguments: 'Crack',
                              ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterMd),
                      Expanded(
                        child: _QuickShortcutCard(
                          icon: Icons.layers_clear_rounded,
                          label: l10n.spalling,
                          iconBg: AppColors.warningContainer,
                          iconColor: AppColors.onWarningContainer,
                          onTap: () =>
                              Navigator.of(
                                context,
                                rootNavigator: true,
                              ).pushNamed(
                                AppRoutes.cameraScanner,
                                arguments: 'Spalling',
                              ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterMd),
                      Expanded(
                        child: _QuickShortcutCard(
                          icon: Icons.photo_library_rounded,
                          label: l10n.gallery,
                          iconBg: context.subtleSurface,
                          iconColor: context.primaryInk,
                          onTap: () => Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pushNamed(AppRoutes.gallerySelection),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterXl),

                  // Visual Statistics Bento (Live Isar Counts)
                  Row(
                    children: [
                      Expanded(
                        child: _BentoStatCard(
                          label: l10n.savedScans,
                          value: '${loaded.totalInspections}',
                          badge: l10n.localDb,
                          badgeBg: AppColors.successContainer,
                          badgeColor: AppColors.onSuccessContainer,
                          icon: Icons.layers_rounded,
                          iconColor: AppColors.secondary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterMd),
                      Expanded(
                        child: _BentoStatCard(
                          label: l10n.alerts,
                          value: '${loaded.activeAlerts}',
                          badge: l10n.visible,
                          badgeBg: Colors.transparent,
                          badgeColor: AppColors.secondary,
                          icon: Icons.verified_rounded,
                          iconColor: AppColors.success,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterXl),

                  // Recent Inspections Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.recentInspections,
                        style: textTheme.headlineMedium,
                      ),
                      TextButton(
                        onPressed:
                            onOpenHistory ??
                            () => Navigator.of(context)
                                .pushReplacementNamed(AppRoutes.scanHistory),
                        child: Text(
                          l10n.seeAll,
                          style: textTheme.labelMedium?.copyWith(
                            color: AppColors.secondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterMd),

                  if (loaded.recentScans.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.gutterXl),
                      decoration: BoxDecoration(
                        color: context.cardBg,
                        borderRadius: BorderRadius.circular(AppRadii.xxl),
                        border: Border.all(color: context.cardBorder),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.add_a_photo_outlined,
                            color: AppColors.secondary,
                            size: 32,
                          ),
                          const SizedBox(height: AppSpacing.gutterSm),
                          Text(
                            l10n.noInspectionsYet,
                            style: textTheme.titleLarge,
                          ),
                          const SizedBox(height: AppSpacing.gutterXs),
                          Text(
                            l10n.noInspectionsBody,
                            textAlign: TextAlign.center,
                            style: textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    )
                  else
                    ...loaded.recentScans.map(
                      (scan) => Padding(
                        padding: const EdgeInsets.only(
                          bottom: AppSpacing.gutterMd,
                        ),
                        child: _RecentInspectionCard(
                          scan: scan,
                          onTap: () => Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pushNamed(AppRoutes.scanResults, arguments: scan),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _QuickShortcutCard extends StatelessWidget {
  const _QuickShortcutCard({
    required this.icon,
    required this.label,
    required this.iconBg,
    required this.iconColor,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color iconBg;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: context.cardBg,
      borderRadius: BorderRadius.circular(AppRadii.xl),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.xl),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.gutterMd),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.xl),
            border: Border.all(color: context.cardBorder),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.05),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(height: AppSpacing.gutterXs),
              Text(
                label,
                style: textTheme.labelMedium?.copyWith(
                  color: context.primaryInk,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BentoStatCard extends StatelessWidget {
  const _BentoStatCard({
    required this.label,
    required this.value,
    required this.badge,
    required this.badgeBg,
    required this.badgeColor,
    required this.icon,
    required this.iconColor,
  });

  final String label;
  final String value;
  final String badge;
  final Color badgeBg;
  final Color badgeColor;
  final IconData icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterLg),
      decoration: BoxDecoration(
        color: context.cardBg,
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: textTheme.labelMedium),
              Icon(icon, color: iconColor, size: 20),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterSm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(value, style: textTheme.displayLarge),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.gutterSm,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(AppRadii.full),
                ),
                child: Text(badge, style: AppTheme.monoSm(color: badgeColor)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RecentInspectionCard extends StatelessWidget {
  const _RecentInspectionCard({required this.scan, required this.onTap});

  final WallScan scan;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final isAlert = scan.condition == ScanCondition.attentionNeeded;
    final badgeBg = scan.condition == ScanCondition.clear
        ? AppColors.successContainer
        : (isAlert ? AppColors.errorContainer : AppColors.warningContainer);
    final badgeText = scan.condition == ScanCondition.clear
        ? AppColors.onSuccessContainer
        : (isAlert ? AppColors.onErrorContainer : AppColors.onWarningContainer);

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
                  width: 80,
                  height: 80,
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
                            '${scan.roomName} · ${scan.wallLabel.split(' ').first}',
                            style: textTheme.titleLarge,
                            maxLines: 2,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.gutterSm),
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
                            l10n.localizeBadgeText(scan.badgeText),
                            style: textTheme.labelSmall?.copyWith(
                              color: badgeText,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.gutterXs),
                    Text(
                      scan.summaryText,
                      style: textTheme.bodyMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.gutterXs),
                    Text(scan.timestampLabel, style: AppTheme.monoSm()),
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
