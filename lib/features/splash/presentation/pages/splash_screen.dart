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
import '../bloc/splash_cubit.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _radarController;
  late final Animation<double> _radarScale;

  @override
  void initState() {
    super.initState();
    _radarController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _radarScale = Tween<double>(begin: 0.92, end: 1.06).animate(
      CurvedAnimation(parent: _radarController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _radarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final mediaSize = MediaQuery.sizeOf(context);
    final mediaPadding = MediaQuery.paddingOf(context);
    final glowSize = (mediaSize.shortestSide * 0.72).clamp(210.0, 300.0);
    final brandScale = glowSize / 300.0;

    return BlocProvider(
      create: (_) => SplashCubit()..initialize(),
      child: Scaffold(
        backgroundColor: AppColors.navyDeep,
        body: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.navyDeep,
                    AppColors.primary,
                    AppColors.navySurface,
                  ],
                ),
              ),
            ),
            const Positioned.fill(
              child: CustomPaint(
                painter: BlueprintGridPainter(cellSize: 32, opacity: 0.14),
              ),
            ),
            Positioned(
              top: mediaPadding.top + mediaSize.height * 0.16,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: glowSize,
                  height: glowSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.electricTeal.withValues(alpha: 0.10),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.electricTeal.withValues(alpha: 0.14),
                        blurRadius: 90,
                        spreadRadius: 24,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.gutterXl,
                  vertical: AppSpacing.gutterXl,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.gutterMd,
                            vertical: AppSpacing.gutterXs,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.navySurface.withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(AppRadii.full),
                            border: Border.all(
                              color: AppColors.electricTeal.withValues(
                                alpha: 0.25,
                              ),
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
                              const SizedBox(width: AppSpacing.gutterSm),
                              Text(
                                AppConstants.engineTag,
                                style: AppTheme.monoSm(
                                  color: AppColors.electricTeal,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          AppConstants.sensorTag,
                          style: AppTheme.monoSm(
                            color: AppColors.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),

                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 184 * brandScale,
                          height: 184 * brandScale,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              ScaleTransition(
                                scale: _radarScale,
                                child: Container(
                                  width: 176 * brandScale,
                                  height: 176 * brandScale,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppColors.electricTeal.withValues(
                                        alpha: 0.22,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                width: 144 * brandScale,
                                height: 144 * brandScale,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.turquoise.withValues(
                                      alpha: 0.30,
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                width: 112 * brandScale,
                                height: 112 * brandScale,
                                decoration: BoxDecoration(
                                  color: AppColors.navySurface.withValues(
                                    alpha: 0.92,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    AppRadii.lg,
                                  ),
                                  border: Border.all(
                                    color: AppColors.electricTeal.withValues(
                                      alpha: 0.42,
                                    ),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.electricTeal.withValues(
                                        alpha: 0.22,
                                      ),
                                      blurRadius: 44,
                                    ),
                                  ],
                                ),
                                child: const CustomPaint(
                                  painter: _BrandReticlePainter(),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.gutterXl),
                        RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: textTheme.displayLarge?.copyWith(
                              color: AppColors.onPrimary,
                            ),
                            children: const [
                              TextSpan(text: 'WallScan '),
                              TextSpan(
                                text: 'AI',
                                style: TextStyle(color: AppColors.electricTeal),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.gutterSm),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 280),
                          child: Text(
                            context.l10n.splashTagline,
                            textAlign: TextAlign.center,
                            style: textTheme.bodyLarge?.copyWith(
                              color: AppColors.onPrimaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),

                    BlocConsumer<SplashCubit, SplashState>(
                      listenWhen: (previous, current) =>
                          current.status == SplashStatus.ready &&
                          current.splashSeen &&
                          !current.navigatedAway,
                      listener: (context, state) {
                        final cubit = context.read<SplashCubit>();
                        cubit.markNavigatedAway();
                        Navigator.of(context).pushReplacementNamed(
                          state.routeToHome
                              ? AppRoutes.home
                              : AppRoutes.onboarding,
                        );
                      },
                      builder: (context, state) {
                        final isReady = state.status == SplashStatus.ready;
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(
                                AppSpacing.gutterLg,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.navySurface.withValues(
                                  alpha: 0.78,
                                ),
                                borderRadius: BorderRadius.circular(
                                  AppRadii.xl,
                                ),
                                border: Border.all(
                                  color: AppColors.navyElevated,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        context.l10n.neuralSurfaceEngine,
                                        style: textTheme.labelMedium?.copyWith(
                                          color: AppColors.onPrimary,
                                        ),
                                      ),
                                      Text(
                                        isReady
                                            ? context.l10n.calibrated
                                            : context.l10n.calibrating,
                                        style: AppTheme.monoSm(
                                          color: AppColors.electricTeal,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: AppSpacing.gutterSm),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(
                                      AppRadii.full,
                                    ),
                                    child: LinearProgressIndicator(
                                      value: state.progress,
                                      minHeight: 6,
                                      backgroundColor: AppColors.navyDeep,
                                      valueColor:
                                          const AlwaysStoppedAnimation<Color>(
                                            AppColors.electricTeal,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: AppSpacing.gutterLg),
                            TurquoiseCtaButton(
                              label: context.l10n.initializeStudio,
                              trailingIcon: Icons.arrow_forward_rounded,
                              onPressed: state.navigatedAway
                                  ? null
                                  : () {
                                      final cubit =
                                          context.read<SplashCubit>();
                                      cubit.markNavigatedAway();
                                      cubit.markSplashSeen();
                                      Navigator.of(context)
                                          .pushReplacementNamed(
                                            state.routeToHome
                                                ? AppRoutes.home
                                                : AppRoutes.onboarding,
                                          );
                                    },
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BrandReticlePainter extends CustomPainter {
  const _BrandReticlePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 64.0;
    final cornerPaint = Paint()
      ..color = AppColors.electricTeal
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    canvas.drawPath(
      Path()
        ..moveTo(12 * s, 18 * s)
        ..lineTo(12 * s, 12 * s)
        ..lineTo(18 * s, 12 * s),
      cornerPaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(46 * s, 12 * s)
        ..lineTo(52 * s, 12 * s)
        ..lineTo(52 * s, 18 * s),
      cornerPaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(52 * s, 46 * s)
        ..lineTo(52 * s, 52 * s)
        ..lineTo(46 * s, 52 * s),
      cornerPaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(18 * s, 52 * s)
        ..lineTo(12 * s, 52 * s)
        ..lineTo(12 * s, 46 * s),
      cornerPaint,
    );

    final wallPaint = Paint()
      ..color = AppColors.onPrimary
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    canvas.drawPath(
      Path()
        ..moveTo(22 * s, 44 * s)
        ..lineTo(22 * s, 24 * s)
        ..lineTo(32 * s, 18 * s)
        ..lineTo(42 * s, 24 * s)
        ..lineTo(42 * s, 44 * s),
      wallPaint,
    );

    canvas.drawLine(
      Offset(32 * s, 18 * s),
      Offset(32 * s, 44 * s),
      Paint()
        ..color = AppColors.turquoise
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(16 * s, 32 * s),
      Offset(48 * s, 32 * s),
      cornerPaint..strokeWidth = 2.0,
    );
    canvas.drawCircle(
      Offset(32 * s, 32 * s),
      3.5 * s,
      Paint()..color = AppColors.electricTeal,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
