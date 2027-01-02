import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/constants/app_constants.dart';
import 'core/localization/app_localizations.dart';
import 'core/localization/locale_cubit.dart';
import 'core/routes/app_routes.dart';
import 'core/services/env_config.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'core/widgets/main_shell_screen.dart';
import 'features/analysis/presentation/pages/ai_analysis_loading_screen.dart';
import 'features/onboarding/presentation/pages/onboarding_screen.dart';
import 'features/scan_result/domain/entities/wall_issue.dart';
import 'features/scan_result/domain/entities/wall_scan.dart';
import 'features/scan_result/presentation/bloc/scan_result_cubit.dart';
import 'features/scan_result/presentation/pages/scan_details_screen.dart';
import 'features/scan_result/presentation/pages/scan_results_screen.dart';
import 'features/scanner/presentation/bloc/scanner_cubit.dart';
import 'features/scanner/presentation/pages/camera_scanner_screen.dart';
import 'features/scanner/presentation/pages/gallery_selection_screen.dart';
import 'features/scanner/presentation/pages/image_preview_screen.dart';
import 'features/settings/presentation/pages/about_privacy_screen.dart';
import 'features/splash/presentation/pages/splash_screen.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EnvConfig.load();
  runApp(const WallScanApp());
}

class WallScanApp extends StatelessWidget {
  const WallScanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => LocaleCubit()..load()),
        BlocProvider(create: (_) => ThemeCubit()..load()),
      ],
      child: BlocBuilder<LocaleCubit, LocaleState>(
        builder: (context, localeState) {
          return BlocBuilder<ThemeCubit, ThemeState>(
            builder: (context, themeState) {
              return MaterialApp(
                title: AppConstants.appName,
                debugShowCheckedModeBanner: false,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeState.themeMode,
                locale: localeState.locale,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                initialRoute: AppRoutes.splash,
                onGenerateRoute: (settings) {
                  switch (settings.name) {
                    case AppRoutes.splash:
                      return buildAppRoute(const SplashScreen(), settings);
                    case AppRoutes.onboarding:
                      return buildAppRoute(const OnboardingScreen(), settings);
                    case AppRoutes.home:
                      return buildAppRoute(
                        const MainShellScreen(initialIndex: 0),
                        settings,
                      );
                    case AppRoutes.cameraScanner:
                      final mode = settings.arguments as String?;
                      return buildAppRoute(
                        CameraScannerScreen(initialMode: mode),
                        settings,
                      );
                    case AppRoutes.gallerySelection:
                      final mode =
                          (settings.arguments as String?) ?? 'Standard AI';
                      return buildAppRoute(
                        GallerySelectionScreen(scanMode: mode),
                        settings,
                      );
                    case AppRoutes.imagePreview:
                      final args =
                          (settings.arguments as ScannerPreviewArgs?) ??
                          const ScannerPreviewArgs();
                      return buildAppRoute(
                        ImagePreviewScreen(args: args),
                        settings,
                      );
                    case AppRoutes.aiAnalysis:
                      final args =
                          (settings.arguments as ScannerPreviewArgs?) ??
                          const ScannerPreviewArgs();
                      return buildAppRoute(
                        AiAnalysisLoadingScreen(args: args),
                        settings,
                      );
                    case AppRoutes.scanResults:
                      final scan = settings.arguments as WallScan?;
                      return buildAppRoute(
                        ScanResultsScreen(scan: scan),
                        settings,
                      );
                    case AppRoutes.scanDetails:
                      final args =
                          settings.arguments
                              as ({
                                WallIssue issue,
                                WallScan scan,
                                ScanResultCubit? cubit,
                              });
                      return buildAppRoute(
                        ScanDetailsScreen(
                          issue: args.issue,
                          scan: args.scan,
                          cubit: args.cubit,
                        ),
                        settings,
                      );
                    case AppRoutes.scanHistory:
                      return buildAppRoute(
                        const MainShellScreen(initialIndex: 1),
                        settings,
                      );
                    case AppRoutes.aboutPrivacy:
                      return buildAppRoute(
                        const AboutPrivacyScreen(),
                        settings,
                      );
                    default:
                      return buildAppRoute(const SplashScreen(), settings);
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}
