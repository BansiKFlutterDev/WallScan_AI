import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Primary turquoise-to-electric-teal gradient CTA button matching Stitch.
class TurquoiseCtaButton extends StatelessWidget {
  const TurquoiseCtaButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.trailingIcon,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isLoading ? null : onPressed,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        child: Ink(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.turquoise, AppColors.electricTeal],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(AppRadii.lg),
            boxShadow: [
              BoxShadow(
                color: AppColors.electricTeal.withValues(alpha: 0.30),
                blurRadius: 28,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.gutterXl,
            vertical: AppSpacing.gutterLg,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isLoading)
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.2,
                    color: AppColors.onTurquoise,
                  ),
                )
              else ...[
                if (icon != null) ...[
                  Icon(icon, color: AppColors.onTurquoise, size: 20),
                  const SizedBox(width: AppSpacing.gutterSm),
                ],
                Flexible(
                  child: Text(
                    label,
                    style: textTheme.labelLarge?.copyWith(
                      color: AppColors.onTurquoise,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (trailingIcon != null) ...[
                  const SizedBox(width: AppSpacing.gutterSm),
                  Icon(trailingIcon, color: AppColors.onTurquoise, size: 20),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Deep midnight navy primary button used on light surfaces (e.g. Onboarding, Results).
class NavyPrimaryButton extends StatelessWidget {
  const NavyPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.trailingIcon,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final IconData? trailingIcon;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(AppRadii.lg),
      elevation: 0,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppRadii.lg),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.gutterXl,
            vertical: AppSpacing.gutterLg,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.lg),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.24),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, color: AppColors.electricTeal, size: 20),
                const SizedBox(width: AppSpacing.gutterSm),
              ],
              Flexible(
                child: Text(
                  label,
                  style: textTheme.labelLarge?.copyWith(
                    color: AppColors.onPrimary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: AppSpacing.gutterSm),
                Icon(trailingIcon, color: AppColors.electricTeal, size: 20),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
