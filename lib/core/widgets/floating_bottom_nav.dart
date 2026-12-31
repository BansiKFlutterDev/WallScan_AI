import 'package:flutter/material.dart';

import '../localization/app_localizations.dart';
import '../routes/app_routes.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

enum NavTab { home, history }

/// Refined floating midnight navy navigation bar with an elevated center scan
/// orb, aligned with WallScan AI's centralized dark navy & teal theme.
class FloatingBottomNav extends StatelessWidget {
  const FloatingBottomNav({
    super.key,
    required this.activeTab,
    this.onTabSelected,
    this.onScanTap,
  });

  final NavTab activeTab;
  final ValueChanged<NavTab>? onTabSelected;
  final VoidCallback? onScanTap;

  static const double _barHeight = 64;
  static const double _orbSize = 58;
  static const double _orbLift = 14;

  void _navigateTo(
    BuildContext context,
    NavTab tab,
    String route,
    bool isCurrent,
  ) {
    if (onTabSelected != null) {
      onTabSelected!(tab);
      return;
    }
    if (isCurrent) return;
    Navigator.of(context).pushReplacementNamed(route);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.pageMargin,
          0,
          AppSpacing.pageMargin,
          AppSpacing.gutterMd,
        ),
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: SizedBox(
              height: _barHeight + _orbLift,
              child: Stack(
                alignment: Alignment.bottomCenter,
                clipBehavior: Clip.none,
                children: [
                  // Floating Midnight Navy Pill Bar
                  Container(
                    height: _barHeight,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(AppRadii.hero),
                      border: Border.all(
                        color: AppColors.navyElevated.withValues(alpha: 0.9),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.navyDeep.withValues(alpha: 0.22),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Material(
                      type: MaterialType.transparency,
                      child: Row(
                        children: [
                          Expanded(
                            child: _NavItem(
                              icon: Icons.home_outlined,
                              activeIcon: Icons.home_rounded,
                              label: context.l10n.navHome,
                              isActive: activeTab == NavTab.home,
                              onTap: () => _navigateTo(
                                context,
                                NavTab.home,
                                AppRoutes.home,
                                activeTab == NavTab.home,
                              ),
                            ),
                          ),
                          const SizedBox(width: _orbSize + AppSpacing.gutterMd),
                          Expanded(
                            child: _NavItem(
                              icon: Icons.history_outlined,
                              activeIcon: Icons.history_rounded,
                              label: context.l10n.navHistory,
                              isActive: activeTab == NavTab.history,
                              onTap: () => _navigateTo(
                                context,
                                NavTab.history,
                                AppRoutes.scanHistory,
                                activeTab == NavTab.history,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Elevated Center Scan Orb
                  Positioned(
                    top: 0,
                    child: _CenterScanOrb(
                      size: _orbSize,
                      onTap: onScanTap ??
                          () => Navigator.of(context, rootNavigator: true)
                              .pushNamed(AppRoutes.cameraScanner),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final foregroundColor =
        isActive ? AppColors.electricTeal : AppColors.onPrimaryContainer;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.hero),
      splashColor: AppColors.electricTeal.withValues(alpha: 0.12),
      highlightColor: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            child: Icon(
              isActive ? activeIcon : icon,
              key: ValueKey<bool>(isActive),
              size: 22,
              color: foregroundColor,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: textTheme.labelSmall?.copyWith(
              fontSize: 11,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              letterSpacing: 0.2,
              color: foregroundColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            width: isActive ? 20 : 0,
            height: 3,
            decoration: BoxDecoration(
              color: AppColors.electricTeal,
              borderRadius: BorderRadius.circular(AppRadii.full),
            ),
          ),
        ],
      ),
    );
  }
}

class _CenterScanOrb extends StatelessWidget {
  const _CenterScanOrb({
    required this.size,
    required this.onTap,
  });

  final double size;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size + 8,
      height: size + 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.navyDeep.withValues(alpha: 0.16),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(4),
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: Ink(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [AppColors.turquoise, AppColors.electricTeal],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
              ),
            ),
            child: const Center(
              child: Icon(
                Icons.center_focus_strong_rounded,
                color: AppColors.onTurquoise,
                size: 26,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
