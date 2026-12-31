import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../home/presentation/bloc/home_cubit.dart';
import '../../../scan_result/data/repositories/isar_scan_repository.dart';

/// Profile & Preferences Screen opened from the Home profile avatar.
/// Shows inspector totals, theme (White/Black), and language (EN/HI).
class AboutPrivacyScreen extends StatelessWidget {
  const AboutPrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          HomeCubit(scanRepository: IsarScanRepository())..startWatching(),
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final l10n = context.l10n;

    final cardBg = isDark
        ? AppColors.navySurface
        : AppColors.surfaceContainerLowest;
    final cardBorder = isDark
        ? AppColors.navyElevated
        : AppColors.surfaceContainer;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageMargin,
            AppSpacing.gutterMd,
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
                      color: cardBg,
                      border: Border.all(color: cardBorder),
                    ),
                    child: Icon(
                      Icons.arrow_back_rounded,
                      color: colors.onSurface,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterMd),
                Expanded(
                  child: Text(
                    l10n.profileTitle,
                    style: textTheme.headlineMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.gutterXl),

            // Profile Header Card
            Container(
              padding: const EdgeInsets.all(AppSpacing.gutterXl),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadii.xxl),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.navyDeep, AppColors.primary],
                ),
                border: Border.all(
                  color: isDark
                      ? AppColors.electricTeal.withValues(alpha: 0.25)
                      : Colors.transparent,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.navySurface,
                      border: Border.all(
                        color: AppColors.electricTeal.withValues(alpha: 0.55),
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      color: AppColors.electricTeal,
                      size: 30,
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
                                l10n.inspectorName,
                                style: textTheme.titleLarge?.copyWith(
                                  color: AppColors.onPrimary,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.gutterSm,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.electricTeal.withValues(
                                  alpha: 0.18,
                                ),
                                borderRadius: BorderRadius.circular(
                                  AppRadii.full,
                                ),
                              ),
                              child: Text(
                                'v${AppConstants.appVersion}',
                                style: AppTheme.monoSm(
                                  color: AppColors.electricTeal,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.profileSubtitle,
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.gutterXl),

            // Total Stats Section
            Text(l10n.overviewStats, style: textTheme.titleLarge),
            const SizedBox(height: AppSpacing.gutterSm),
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                var totalScans = 0;
                var totalAlerts = 0;
                var totalIssues = 0;
                if (state is HomeLoaded) {
                  totalScans = state.totalInspections;
                  totalAlerts = state.activeAlerts;
                  totalIssues = state.totalIssues;
                }

                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: _StatTile(
                          label: l10n.totalScans,
                          value: '$totalScans',
                          icon: Icons.layers_rounded,
                          iconColor: isDark
                              ? AppColors.electricTeal
                              : AppColors.secondary,
                          cardBg: cardBg,
                          cardBorder: cardBorder,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      Expanded(
                        child: _StatTile(
                          label: l10n.totalAlerts,
                          value: '$totalAlerts',
                          icon: Icons.warning_amber_rounded,
                          iconColor: AppColors.warning,
                          cardBg: cardBg,
                          cardBorder: cardBorder,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      Expanded(
                        child: _StatTile(
                          label: l10n.totalIssues,
                          value: '$totalIssues',
                          icon: Icons.troubleshoot_rounded,
                          iconColor: AppColors.error,
                          cardBg: cardBg,
                          cardBorder: cardBorder,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: AppSpacing.gutterXl),

            // Theme Switcher Card (White / Black)
            _ThemeCard(cardBg: cardBg, cardBorder: cardBorder),
            const SizedBox(height: AppSpacing.gutterLg),

            // Language Switcher Card (English / Hindi)
            _LanguageCard(cardBg: cardBg, cardBorder: cardBorder),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconColor,
    required this.cardBg,
    required this.cardBorder,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color iconColor;
  final Color cardBg;
  final Color cardBorder;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterMd),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(AppRadii.xl),
        border: Border.all(color: cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: iconColor),
          const SizedBox(height: AppSpacing.gutterSm),
          Text(value, style: textTheme.headlineMedium),
          const SizedBox(height: 2),
          Text(
            label,
            style: textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}

class _ThemeCard extends StatelessWidget {
  const _ThemeCard({
    required this.cardBg,
    required this.cardBorder,
  });

  final Color cardBg;
  final Color cardBorder;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, themeState) {
        return Container(
          padding: const EdgeInsets.all(AppSpacing.gutterLg),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(AppRadii.xxl),
            border: Border.all(color: cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    isDark
                        ? Icons.dark_mode_rounded
                        : Icons.light_mode_rounded,
                    color: isDark
                        ? AppColors.electricTeal
                        : AppColors.secondary,
                    size: 22,
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.themeLabel, style: textTheme.titleLarge),
                        Text(l10n.themeSubtitle, style: textTheme.bodyMedium),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Row(
                children: [
                  Expanded(
                    child: _SelectionTile(
                      label: l10n.lightThemeLabel,
                      icon: Icons.light_mode_rounded,
                      selected: themeState.isLight,
                      onTap: () => context
                          .read<ThemeCubit>()
                          .setThemeMode(ThemeMode.light),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  Expanded(
                    child: _SelectionTile(
                      label: l10n.darkThemeLabel,
                      icon: Icons.dark_mode_rounded,
                      selected: themeState.isDark,
                      onTap: () => context
                          .read<ThemeCubit>()
                          .setThemeMode(ThemeMode.dark),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _LanguageCard extends StatelessWidget {
  const _LanguageCard({
    required this.cardBg,
    required this.cardBorder,
  });

  final Color cardBg;
  final Color cardBorder;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<LocaleCubit, LocaleState>(
      builder: (context, localeState) {
        return Container(
          padding: const EdgeInsets.all(AppSpacing.gutterLg),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(AppRadii.xxl),
            border: Border.all(color: cardBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.translate_rounded,
                    color: isDark
                        ? AppColors.electricTeal
                        : AppColors.secondary,
                    size: 22,
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.languageLabel, style: textTheme.titleLarge),
                        Text(
                          l10n.languageSubtitle,
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Row(
                children: [
                  Expanded(
                    child: _SelectionTile(
                      label: l10n.english,
                      badgeText: 'EN',
                      selected: localeState.isEnglish,
                      onTap: () => context
                          .read<LocaleCubit>()
                          .setLocale(const Locale('en')),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  Expanded(
                    child: _SelectionTile(
                      label: l10n.hindi,
                      badgeText: 'हिं',
                      selected: localeState.isHindi,
                      onTap: () => context
                          .read<LocaleCubit>()
                          .setLocale(const Locale('hi')),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SelectionTile extends StatelessWidget {
  const _SelectionTile({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    this.badgeText,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;
  final String? badgeText;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bg = selected
        ? (isDark ? AppColors.navyDeep : AppColors.primary)
        : (isDark ? AppColors.navyDeep.withValues(alpha: 0.45) : AppColors.surfaceContainer);
    final borderColor = selected
        ? AppColors.electricTeal
        : (isDark ? AppColors.navyElevated : AppColors.outlineVariant);
    final fg = selected
        ? AppColors.onPrimary
        : (isDark ? AppColors.onPrimaryContainer : AppColors.onSurface);

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(AppRadii.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.gutterMd,
            vertical: AppSpacing.gutterMd,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.lg),
            border: Border.all(color: borderColor, width: selected ? 1.5 : 1),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null)
                Icon(
                  icon,
                  size: 18,
                  color: selected ? AppColors.electricTeal : fg,
                )
              else if (badgeText != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? AppColors.electricTeal.withValues(alpha: 0.20)
                        : (isDark
                              ? AppColors.navyElevated
                              : AppColors.surfaceContainerLowest),
                    borderRadius: BorderRadius.circular(AppRadii.sm),
                  ),
                  child: Text(
                    badgeText!,
                    style: AppTheme.monoSm(
                      color: selected ? AppColors.electricTeal : fg,
                    ),
                  ),
                ),
              const SizedBox(width: AppSpacing.gutterSm),
              Flexible(
                child: Text(
                  label,
                  style: textTheme.labelLarge?.copyWith(color: fg),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
