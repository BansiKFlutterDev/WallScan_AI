import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/blueprint_grid_painter.dart';
import '../../../../core/widgets/turquoise_cta_button.dart';
import '../bloc/onboarding_cubit.dart';

/// Onboarding Screen matching Stitch `Onboarding.html`.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToHome(BuildContext context) {
    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final heroHeight = (screenHeight * 0.50).clamp(320.0, 470.0);

    return BlocProvider(
      create: (_) => OnboardingCubit(),
      child: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          final l10n = context.l10n;
          final step = state.steps[state.currentPage];
          final (
            reticleTitle,
            reticleSubtitle,
            reticleBadge,
            headline,
            description,
          ) = switch (state.currentPage) {
            0 => (
              l10n.onboarding1Title,
              l10n.onboarding1Subtitle,
              l10n.onboarding1Badge,
              l10n.onboarding1Headline,
              l10n.onboarding1Desc,
            ),
            1 => (
              l10n.onboarding2Title,
              l10n.onboarding2Subtitle,
              l10n.onboarding2Badge,
              l10n.onboarding2Headline,
              l10n.onboarding2Desc,
            ),
            _ => (
              l10n.onboarding3Title,
              l10n.onboarding3Subtitle,
              l10n.onboarding3Badge,
              l10n.onboarding3Headline,
              l10n.onboarding3Desc,
            ),
          };

          return Scaffold(
            backgroundColor: context.scaffoldBg,
            body: Column(
              children: [
                // Architectural Wall Photography Hero
                SizedBox(
                  height: heroHeight,
                  width: double.infinity,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(AppRadii.hero),
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        PageView.builder(
                          controller: _pageController,
                          itemCount: state.steps.length,
                          onPageChanged: (index) {
                            context.read<OnboardingCubit>().setPage(index);
                          },
                          itemBuilder: (context, index) {
                            return _OnboardingHeroVisual(stepIndex: index);
                          },
                        ),
                        // Gradient scrim
                        IgnorePointer(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  AppColors.navyDeep.withValues(alpha: 0.35),
                                  AppColors.navyDeep.withValues(alpha: 0.15),
                                  AppColors.navyDeep.withValues(alpha: 0.80),
                                ],
                              ),
                            ),
                          ),
                        ),
                        // Top Bar
                        SafeArea(
                          bottom: false,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.pageMargin,
                              vertical: AppSpacing.gutterLg,
                            ),
                            child: Align(
                              alignment: Alignment.topCenter,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.gutterMd,
                                      vertical: AppSpacing.gutterXs,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.navyDeep.withValues(
                                        alpha: 0.75,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        AppRadii.full,
                                      ),
                                      border: Border.all(
                                        color: AppColors.electricTeal
                                            .withValues(alpha: 0.30),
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
                                        const SizedBox(
                                          width: AppSpacing.gutterSm,
                                        ),
                                        Text(
                                          AppConstants.appName,
                                          style: textTheme.labelMedium
                                              ?.copyWith(
                                                color: AppColors.onPrimary,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () => _goToHome(context),
                                    style: TextButton.styleFrom(
                                      backgroundColor: AppColors.navyDeep
                                          .withValues(alpha: 0.65),
                                      foregroundColor: AppColors.onPrimary,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: AppSpacing.gutterMd,
                                        vertical: AppSpacing.gutterXs,
                                      ),
                                      shape: const StadiumBorder(),
                                    ),
                                    child: Text(
                                      l10n.skip,
                                      style: textTheme.labelMedium?.copyWith(
                                        color: AppColors.onPrimary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        // Spatial Mapping Glassmorphic Reticle
                        Positioned(
                          left: AppSpacing.pageMargin,
                          right: AppSpacing.pageMargin,
                          bottom: AppSpacing.gutterXl,
                          child: Container(
                            padding: const EdgeInsets.all(AppSpacing.gutterLg),
                            decoration: BoxDecoration(
                              color: AppColors.navyDeep.withValues(alpha: 0.78),
                              borderRadius: BorderRadius.circular(AppRadii.xxl),
                              border: Border.all(
                                color: AppColors.electricTeal.withValues(
                                  alpha: 0.30,
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: AppColors.electricTeal.withValues(
                                      alpha: 0.15,
                                    ),
                                    borderRadius: BorderRadius.circular(
                                      AppRadii.md,
                                    ),
                                    border: Border.all(
                                      color: AppColors.electricTeal.withValues(
                                        alpha: 0.40,
                                      ),
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.center_focus_strong_rounded,
                                    color: AppColors.electricTeal,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.gutterMd),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        reticleTitle,
                                        style: textTheme.titleLarge?.copyWith(
                                          color: AppColors.onPrimary,
                                        ),
                                      ),
                                      Text(
                                        reticleSubtitle,
                                        style: AppTheme.monoSm(
                                          color: AppColors.electricTeal,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.gutterSm,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.turquoise,
                                    borderRadius: BorderRadius.circular(
                                      AppRadii.full,
                                    ),
                                  ),
                                  child: Text(
                                    reticleBadge,
                                    style: textTheme.labelSmall?.copyWith(
                                      color: AppColors.onTurquoise,
                                    ),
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

                // Editorial Introduction & Action
                Expanded(
                  child: SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.pageMargin,
                        vertical: AppSpacing.gutterXl,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Step Indicators
                              Row(
                                children: List.generate(state.steps.length, (
                                  index,
                                ) {
                                  final isActive = index == state.currentPage;
                                  return AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    margin: const EdgeInsets.only(
                                      right: AppSpacing.gutterSm,
                                    ),
                                    width: isActive ? 40 : 12,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: isActive
                                          ? AppColors.secondary
                                          : AppColors.outlineVariant,
                                      borderRadius: BorderRadius.circular(
                                        AppRadii.full,
                                      ),
                                    ),
                                  );
                                }),
                              ),
                              const SizedBox(height: AppSpacing.gutterMd),
                              Text(
                                headline,
                                style: textTheme.displayLarge,
                              ),
                              const SizedBox(height: AppSpacing.gutterMd),
                              Text(
                                description,
                                style: textTheme.bodyLarge?.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          NavyPrimaryButton(
                            label: state.isLastPage
                                ? l10n.getStarted
                                : l10n.continueText,
                            trailingIcon: Icons.arrow_forward_rounded,
                            onPressed: () {
                              if (state.isLastPage) {
                                _goToHome(context);
                              } else {
                                final next = state.currentPage + 1;
                                _pageController.animateToPage(
                                  next,
                                  duration: const Duration(milliseconds: 260),
                                  curve: Curves.easeOutCubic,
                                );
                                context.read<OnboardingCubit>().nextPage();
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _OnboardingHeroVisual extends StatelessWidget {
  const _OnboardingHeroVisual({required this.stepIndex});

  final int stepIndex;

  @override
  Widget build(BuildContext context) {
    final (IconData icon, List<Color> gradientColors) = switch (stepIndex) {
      0 => (
        Icons.document_scanner_rounded,
        const [AppColors.navyDeep, AppColors.primary, AppColors.navyElevated],
      ),
      1 => (
        Icons.visibility_rounded,
        const [AppColors.navyDeep, AppColors.navySurface, Color(0xFF0E3A47)],
      ),
      _ => (
        Icons.shield_rounded,
        const [AppColors.navyDeep, AppColors.primary, Color(0xFF0D3B38)],
      ),
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const CustomPaint(
            painter: BlueprintGridPainter(cellSize: 28, opacity: 0.14),
          ),
          // Ambient electric-teal glow behind centerpiece icon
          Align(
            alignment: const Alignment(0, -0.18),
            child: Container(
              width: 190,
              height: 190,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.electricTeal.withValues(alpha: 0.09),
                border: Border.all(
                  color: AppColors.electricTeal.withValues(alpha: 0.22),
                  width: 1.5,
                ),
              ),
              child: Center(
                child: Container(
                  width: 132,
                  height: 132,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.navyDeep.withValues(alpha: 0.55),
                    border: Border.all(
                      color: AppColors.turquoise.withValues(alpha: 0.35),
                      width: 1.5,
                    ),
                  ),
                  child: Icon(
                    icon,
                    size: 58,
                    color: AppColors.electricTeal,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
