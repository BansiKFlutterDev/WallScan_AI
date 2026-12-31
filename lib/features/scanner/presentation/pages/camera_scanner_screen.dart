import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/localization/app_localizations.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/blueprint_grid_painter.dart';
import '../bloc/scanner_cubit.dart';

class CameraScannerScreen extends StatelessWidget {
  const CameraScannerScreen({super.key, this.initialMode});

  final String? initialMode;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = ScannerCubit();
        if (initialMode != null && initialMode!.isNotEmpty) {
          cubit.setMode(initialMode!);
        }
        return cubit;
      },
      child: const _CameraScannerView(),
    );
  }
}

class _CameraScannerView extends StatefulWidget {
  const _CameraScannerView();

  @override
  State<_CameraScannerView> createState() => _CameraScannerViewState();
}

class _CameraScannerViewState extends State<_CameraScannerView>
    with WidgetsBindingObserver {
  List<CameraDescription> _cameras = const [];
  CameraController? _cameraController;
  CameraController? _initializingController;
  Future<void>? _activeInitFuture;
  int _selectedCameraIndex = 0;
  int _initGeneration = 0;
  bool _isDisposed = false;
  bool _isNavigatingToPreview = false;
  Timer? _permissionRetryTimer;
  Timer? _errorSnackBarDebounce;
  int _autoRetryAttempts = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _initializeCameras();
        _schedulePermissionAutoRetry();
      }
    });
  }

  @override
  void dispose() {
    _isDisposed = true;
    _permissionRetryTimer?.cancel();
    _errorSnackBarDebounce?.cancel();
    _initGeneration++;
    WidgetsBinding.instance.removeObserver(this);
    final controller = _cameraController;
    _cameraController = null;
    final initController = _initializingController;
    final initFuture = _activeInitFuture;
    _initializingController = null;
    _activeInitFuture = null;
    if (controller != null) {
      unawaited(_safeDisposeController(controller));
    }
    if (initController != null && !identical(initController, controller)) {
      unawaited(
        _safeDisposeController(initController, waitForInit: initFuture),
      );
    }
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_isDisposed) return;

    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      _disposeCameraController(notifyCubit: true);
    } else if (state == AppLifecycleState.resumed && !_isNavigatingToPreview) {
      _initializeCameraAtIndex(_selectedCameraIndex);
    }
  }

  void _schedulePermissionAutoRetry() {
    _permissionRetryTimer?.cancel();
    _permissionRetryTimer = Timer.periodic(
      const Duration(milliseconds: 1500),
      (timer) {
        if (_isDisposed || !mounted) {
          timer.cancel();
          return;
        }
        final cubit = context.read<ScannerCubit>();
        if (cubit.state.isCameraReady) {
          _autoRetryAttempts = 0;
          timer.cancel();
          return;
        }
        if (_isNavigatingToPreview || _activeInitFuture != null) return;
        final hasRecoverableError =
            cubit.state.isPermissionDenied ||
            cubit.state.cameraErrorMessage != null;
        if (!hasRecoverableError) return;
        _autoRetryAttempts++;
        if (_autoRetryAttempts > 6) {
          timer.cancel();
          return;
        }
        _initializeCameras();
      },
    );
  }

  Future<void> _retryCameraNow() async {
    _permissionRetryTimer?.cancel();
    _autoRetryAttempts = 0;
    await _initializeCameras();
    if (_isDisposed || !mounted) return;
    _schedulePermissionAutoRetry();
  }

  Future<void> _safeDisposeController(
    CameraController? controller, {
    Future<void>? waitForInit,
  }) async {
    if (controller == null) return;
    if (waitForInit != null) {
      try {
        await waitForInit;
      } catch (_) {
      }
    }
    try {
      if (controller.value.isInitialized &&
          controller.value.flashMode != FlashMode.off) {
        await controller.setFlashMode(FlashMode.off);
      }
    } catch (_) {
    }
    try {
      await controller.dispose();
    } catch (_) {
    }
  }

  Future<void> _disposeCameraController({bool notifyCubit = false}) async {
    _initGeneration++;
    final controller = _cameraController;
    _cameraController = null;
    final initController = _initializingController;
    final initFuture = _activeInitFuture;
    _initializingController = null;
    _activeInitFuture = null;

    if (controller != null) {
      await _safeDisposeController(controller);
    }
    if (initController != null && !identical(initController, controller)) {
      await _safeDisposeController(initController, waitForInit: initFuture);
    }
    if (notifyCubit && mounted && !_isDisposed) {
      context.read<ScannerCubit>().setCameraDisposed();
    }
  }

  Future<void> _initializeCameras() async {
    if (_isDisposed || !mounted) return;
    final cubit = context.read<ScannerCubit>();
    cubit.setCameraInitializing();

    try {
      final cameras = await availableCameras();
      if (_isDisposed || !mounted) return;

      if (cameras.isEmpty) {
        cubit.setCameraError(
          message:
              'No camera detected on this device. You can select a wall photo from the gallery instead.',
        );
        return;
      }

      _cameras = cameras;
      final backIndex = cameras.indexWhere(
        (camera) => camera.lensDirection == CameraLensDirection.back,
      );
      _selectedCameraIndex = backIndex >= 0 ? backIndex : 0;

      await _initializeCameraAtIndex(_selectedCameraIndex);
    } on CameraException catch (e) {
      if (_isDisposed || !mounted) return;
      _handleCameraException(e);
    } catch (_) {
      if (_isDisposed || !mounted) return;
      cubit.setCameraError(
        message:
            'Unable to access device cameras. Please retry or choose a photo from the gallery.',
      );
      _schedulePermissionAutoRetry();
    }
  }

  Future<void> _initializeCameraAtIndex(int index) async {
    if (_isDisposed || !mounted) return;
    if (_cameras.isEmpty) {
      await _initializeCameras();
      return;
    }

    final safeIndex = index % _cameras.length;
    final cubit = context.read<ScannerCubit>();
    cubit.setCameraInitializing();

    final currentGen = ++_initGeneration;
    final previousController = _cameraController;
    _cameraController = null;
    final pendingController = _initializingController;
    final pendingInit = _activeInitFuture;
    _initializingController = null;
    _activeInitFuture = null;

    if (previousController != null) {
      await _safeDisposeController(previousController);
    }
    if (pendingController != null &&
        !identical(pendingController, previousController)) {
      await _safeDisposeController(pendingController, waitForInit: pendingInit);
    }

    if (_isDisposed || !mounted || currentGen != _initGeneration) return;

    final description = _cameras[safeIndex];
    final controller = CameraController(
      description,
      ResolutionPreset.high,
      enableAudio: false,
    );
    final initFuture = controller.initialize();
    _initializingController = controller;
    _activeInitFuture = initFuture;

    try {
      await initFuture;
      if (_activeInitFuture == initFuture) {
        _initializingController = null;
        _activeInitFuture = null;
      }
      if (_isDisposed || !mounted || currentGen != _initGeneration) {
        await _safeDisposeController(controller);
        return;
      }

      final isFront = description.lensDirection == CameraLensDirection.front;
      var flashOn = false;
      if (!isFront && cubit.state.flashEnabled) {
        try {
          await controller.setFlashMode(FlashMode.torch);
          flashOn = true;
        } catch (_) {
          flashOn = false;
        }
      } else {
        try {
          await controller.setFlashMode(FlashMode.off);
        } catch (_) {
        }
      }

      _selectedCameraIndex = safeIndex;
      _cameraController = controller;

      cubit.setCameraReady(
        canSwitchCamera: _cameras.length > 1,
        isFrontCamera: isFront,
        flashEnabled: flashOn,
      );
    } on CameraException catch (e) {
      if (_activeInitFuture == initFuture) {
        _initializingController = null;
        _activeInitFuture = null;
      }
      await _safeDisposeController(controller);
      if (_isDisposed || !mounted || currentGen != _initGeneration) return;
      _handleCameraException(e);
    } catch (_) {
      if (_activeInitFuture == initFuture) {
        _initializingController = null;
        _activeInitFuture = null;
      }
      await _safeDisposeController(controller);
      if (_isDisposed || !mounted || currentGen != _initGeneration) return;
      cubit.setCameraError(
        message:
            'Camera failed to initialize. Please retry or select a wall photo from the gallery.',
      );
      _schedulePermissionAutoRetry();
    }
  }

  void _handleCameraException(CameraException e) {
    if (!mounted) return;
    final code = e.code.toLowerCase();
    final desc = (e.description ?? '').toLowerCase();
    final isDenied =
        code.contains('accessdenied') ||
        code.contains('accessrestricted') ||
        code.contains('permission') ||
        desc.contains('permission') ||
        desc.contains('denied');

    final message = isDenied
        ? 'Camera permission is required to scan visible wall surfaces. Please allow camera access in your device settings and tap Retry.'
        : (e.description?.isNotEmpty == true
              ? e.description!
              : 'Unable to initialize camera (${e.code}). Please try again.');

    context.read<ScannerCubit>().setCameraError(
      message: message,
      isPermissionDenied: isDenied,
    );
    _schedulePermissionAutoRetry();
  }

  Future<void> _toggleFlash() async {
    final cubit = context.read<ScannerCubit>();
    final controller = _cameraController;
    if (controller == null || !controller.value.isInitialized) return;

    if (cubit.state.isFrontCamera) {
      cubit.setError('Flash is not available on the front camera.');
      return;
    }

    final nextEnabled = !cubit.state.flashEnabled;
    try {
      await controller.setFlashMode(
        nextEnabled ? FlashMode.torch : FlashMode.off,
      );
      if (!mounted) return;
      cubit.setFlashEnabled(nextEnabled);
    } on CameraException {
      if (!mounted) return;
      cubit.setError('Flash is not supported on this camera.');
    }
  }

  Future<void> _switchCamera() async {
    if (_cameras.length < 2) return;
    final cubit = context.read<ScannerCubit>();
    if (cubit.state.isCapturing || cubit.state.isInitializingCamera) return;

    final nextIndex = (_selectedCameraIndex + 1) % _cameras.length;
    await _initializeCameraAtIndex(nextIndex);
  }

  Future<void> _captureWall(String mode) async {
    final cubit = context.read<ScannerCubit>();
    final controller = _cameraController;

    if (controller == null ||
        !controller.value.isInitialized ||
        controller.value.isTakingPicture ||
        cubit.state.isCapturing) {
      return;
    }

    cubit.setCapturing(true);
    String? rawPath;
    try {
      final photo = await controller.takePicture();
      rawPath = photo.path;
    } on CameraException catch (e) {
      if (!mounted) return;
      cubit.setError(
        e.description?.isNotEmpty == true
            ? 'Capture failed: ${e.description}'
            : 'Unable to capture photo. Please try again.',
      );
      return;
    } catch (_) {
      if (!mounted) return;
      cubit.setError('Unable to capture photo. Please try again.');
      return;
    }

    if (!mounted) return;
    final persistedPath = await cubit.persistCapturedImage(rawPath);
    if (!mounted || persistedPath == null) return;

    _isNavigatingToPreview = true;
    try {
      if (controller.value.isInitialized) {
        if (controller.value.flashMode != FlashMode.off) {
          await controller.setFlashMode(FlashMode.off);
          if (mounted) cubit.setFlashEnabled(false);
        }
        await controller.pausePreview();
      }
    } catch (_) {
    }

    if (!mounted) return;
    await Navigator.of(context).pushNamed(
      AppRoutes.imagePreview,
      arguments: ScannerPreviewArgs(
        imagePath: persistedPath,
        wallLocation: 'Wall Surface · Camera',
        scanMode: mode,
      ),
    );
    _isNavigatingToPreview = false;

    if (!mounted || _isDisposed) return;
    if (_activeInitFuture != null) return;
    final activeController = _cameraController;
    if (activeController == null || !activeController.value.isInitialized) {
      await _initializeCameraAtIndex(_selectedCameraIndex);
    } else {
      try {
        await activeController.resumePreview();
      } catch (_) {
        await _initializeCameraAtIndex(_selectedCameraIndex);
      }
    }
  }

  Future<void> _openGallery(String mode) async {
    _isNavigatingToPreview = true;
    final controller = _cameraController;
    try {
      if (controller != null && controller.value.isInitialized) {
        if (controller.value.flashMode != FlashMode.off) {
          await controller.setFlashMode(FlashMode.off);
          if (mounted) context.read<ScannerCubit>().setFlashEnabled(false);
        }
        await controller.pausePreview();
      }
    } catch (_) {
    }

    if (!mounted) return;
    await Navigator.of(
      context,
    ).pushNamed(AppRoutes.gallerySelection, arguments: mode);
    _isNavigatingToPreview = false;

    if (!mounted || _isDisposed) return;
    if (_activeInitFuture != null) return;
    final activeController = _cameraController;
    if (activeController == null || !activeController.value.isInitialized) {
      await _initializeCameraAtIndex(_selectedCameraIndex);
    } else {
      try {
        await activeController.resumePreview();
      } catch (_) {
        await _initializeCameraAtIndex(_selectedCameraIndex);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final mediaWidth = MediaQuery.sizeOf(context).width;
    final captureSize = (mediaWidth * 0.21).clamp(68.0, 88.0);
    final previewMaxWidth = (
      mediaWidth - (2 * AppSpacing.pageMargin) - (2 * AppSpacing.gutterXl)
    ).clamp(220.0, 310.0);

    return BlocConsumer<ScannerCubit, ScannerState>(
      listenWhen: (prev, curr) =>
          (curr.errorMessage != null &&
              curr.errorMessage != prev.errorMessage) ||
          curr.cameraErrorMessage != prev.cameraErrorMessage,
      listener: (context, state) {
        final cubit = context.read<ScannerCubit>();

        if (state.errorMessage != null) {
          final message = state.errorMessage!;
          cubit.clearError();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              behavior: SnackBarBehavior.floating,
            ),
          );
          return;
        }

        final cameraError = state.cameraErrorMessage;
        _errorSnackBarDebounce?.cancel();
        if (cameraError == null ||
            state.isCameraReady ||
            state.isPermissionDenied) {
          return;
        }
        _errorSnackBarDebounce = Timer(
          const Duration(milliseconds: 1200),
          () {
            if (_isDisposed || !mounted) return;
            final current = context.read<ScannerCubit>().state;
            if (current.isCameraReady || current.isPermissionDenied) return;
            final persistentError = current.cameraErrorMessage;
            if (persistentError == null || persistentError != cameraError) {
              return;
            }
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(persistentError),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
        );
      },
      builder: (context, state) {
        final controller = _cameraController;
        final hasLivePreview =
            state.isCameraReady &&
            controller != null &&
            controller.value.isInitialized;

        return Scaffold(
          backgroundColor: AppColors.navyDeep,
          body: Stack(
            fit: StackFit.expand,
            children: [
              if (hasLivePreview)
                _FullScreenCameraPreview(controller: controller)
              else ...[
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.navyDeep,
                        AppColors.primary,
                        AppColors.navyDeep,
                      ],
                    ),
                  ),
                ),
                const CustomPaint(
                  painter: BlueprintGridPainter(cellSize: 32, opacity: 0.12),
                ),
              ],

              IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.navyDeep.withValues(alpha: 0.62),
                        Colors.transparent,
                        Colors.transparent,
                        AppColors.navyDeep.withValues(alpha: 0.72),
                      ],
                      stops: const [0.0, 0.22, 0.72, 1.0],
                    ),
                  ),
                ),
              ),

              SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.pageMargin,
                        AppSpacing.gutterMd,
                        AppSpacing.pageMargin,
                        0,
                      ),
                      child: Row(
                        children: [
                          _HudCircleButton(
                            icon: Icons.close_rounded,
                            color: AppColors.onPrimary,
                            tooltip: l10n.closeScanner,
                            onTap: () => Navigator.of(context).pop(),
                          ),
                          Expanded(
                            child: Center(
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.gutterSm,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.gutterMd,
                                  vertical: AppSpacing.gutterXs + 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.navyDeep.withValues(
                                    alpha: 0.78,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    AppRadii.full,
                                  ),
                                  border: Border.all(
                                    color: AppColors.electricTeal.withValues(
                                      alpha: 0.40,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: hasLivePreview
                                            ? AppColors.electricTeal
                                            : (state.cameraErrorMessage != null
                                                  ? AppColors.error
                                                  : AppColors.warning),
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.gutterSm),
                                    Flexible(
                                      child: Text(
                                        hasLivePreview
                                            ? l10n.liveCameraReady
                                            : (state.cameraErrorMessage != null
                                                  ? l10n.cameraUnavailable
                                                  : l10n.initializingCamera),
                                        style: AppTheme.monoSm(
                                          color: AppColors.onPrimary,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          _HudCircleButton(
                            icon: state.flashEnabled
                                ? Icons.flash_on_rounded
                                : Icons.flash_off_rounded,
                            color: state.flashEnabled
                                ? AppColors.turquoise
                                : (hasLivePreview && !state.isFrontCamera
                                      ? AppColors.electricTeal
                                      : AppColors.onPrimaryContainer),
                            tooltip: l10n.toggleFlash,
                            onTap: hasLivePreview ? _toggleFlash : null,
                          ),
                          const SizedBox(width: AppSpacing.gutterSm),
                          _HudCircleButton(
                            icon: Icons.cameraswitch_rounded,
                            color: state.canSwitchCamera && hasLivePreview
                                ? AppColors.electricTeal
                                : AppColors.onPrimaryContainer,
                            tooltip: l10n.switchCamera,
                            onTap: state.canSwitchCamera && hasLivePreview
                                ? _switchCamera
                                : null,
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.gutterXl,
                          vertical: AppSpacing.gutterLg,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (state.cameraErrorMessage != null)
                              Flexible(
                                child: SingleChildScrollView(
                                  child: _CameraErrorCard(
                                    message: state.cameraErrorMessage!,
                                    isPermissionDenied:
                                        state.isPermissionDenied,
                                    onRetry: _retryCameraNow,
                                  ),
                                ),
                              )
                            else if (!hasLivePreview)
                              Flexible(
                                child: SingleChildScrollView(
                                  child: const _CameraLoadingCard(),
                                ),
                              )
                            else
                              Flexible(
                                child: AspectRatio(
                                  aspectRatio: 3 / 4,
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(
                                      maxWidth: previewMaxWidth,
                                    ),
                                    child: Stack(
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              AppRadii.lg,
                                            ),
                                            border: Border.all(
                                              color: AppColors.electricTeal
                                                  .withValues(alpha: 0.30),
                                            ),
                                          ),
                                        ),
                                        if (state.gridEnabled) ...[
                                          Positioned(
                                            left: 24,
                                            right: 24,
                                            top: 0,
                                            bottom: 0,
                                            child: Center(
                                              child: Container(
                                                height: 1,
                                                color: AppColors.electricTeal
                                                    .withValues(alpha: 0.28),
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            top: 24,
                                            bottom: 24,
                                            left: 0,
                                            right: 0,
                                            child: Center(
                                              child: Container(
                                                width: 1,
                                                color: AppColors.electricTeal
                                                    .withValues(alpha: 0.28),
                                              ),
                                            ),
                                          ),
                                        ],
                                        const Positioned.fill(
                                          child: CustomPaint(
                                            painter: _CornerBracketsPainter(),
                                          ),
                                        ),
                                        Center(
                                          child: Container(
                                            width: 56,
                                            height: 56,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: AppColors.navyDeep
                                                  .withValues(alpha: 0.18),
                                              border: Border.all(
                                                color: AppColors.electricTeal
                                                    .withValues(alpha: 0.65),
                                              ),
                                            ),
                                            child: Center(
                                              child: Container(
                                                width: 8,
                                                height: 8,
                                                decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: AppColors.electricTeal,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            const SizedBox(height: AppSpacing.gutterMd),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.gutterLg,
                                vertical: AppSpacing.gutterXs + 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.navyDeep.withValues(
                                  alpha: 0.78,
                                ),
                                borderRadius: BorderRadius.circular(
                                  AppRadii.full,
                                ),
                                border: Border.all(
                                  color: AppColors.electricTeal.withValues(
                                    alpha: 0.25,
                                  ),
                                ),
                              ),
                              child: Text(
                                hasLivePreview
                                    ? l10n.alignWallHint
                                    : (state.cameraErrorMessage != null
                                          ? l10n.chooseGalleryBelow
                                          : l10n.startingCamera),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.labelMedium?.copyWith(
                                  color: AppColors.onPrimary,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.pageMargin,
                        0,
                        AppSpacing.pageMargin,
                        AppSpacing.gutterXl,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.gutterMd,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                                _DeckSquareButton(
                                  icon: Icons.photo_library_rounded,
                                  color: AppColors.onPrimary,
                                  tooltip: l10n.openGallery,
                                  onTap: () => _openGallery(state.selectedMode),
                                ),
                                GestureDetector(
                                  onTap: (state.isCapturing || !hasLivePreview)
                                      ? null
                                      : () => _captureWall(state.selectedMode),
                                  child: AnimatedOpacity(
                                    duration: const Duration(milliseconds: 150),
                                    opacity: hasLivePreview ? 1.0 : 0.45,
                                    child: Container(
                                      width: captureSize,
                                      height: captureSize,
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: const LinearGradient(
                                          colors: [
                                            AppColors.turquoise,
                                            AppColors.electricTeal,
                                          ],
                                          begin: Alignment.bottomLeft,
                                          end: Alignment.topRight,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColors.electricTeal
                                                .withValues(alpha: 0.50),
                                            blurRadius: 32,
                                          ),
                                        ],
                                      ),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: AppColors.surfaceBright,
                                          border: Border.all(
                                            color: AppColors.primary,
                                            width: 4,
                                          ),
                                        ),
                                        child: Center(
                                          child: state.isCapturing
                                              ? const SizedBox(
                                                  width: 22,
                                                  height: 22,
                                                  child:
                                                      CircularProgressIndicator(
                                                        strokeWidth: 2.5,
                                                        color:
                                                            AppColors.secondary,
                                                      ),
                                                )
                                              : Container(
                                                  width: 16,
                                                  height: 16,
                                                  decoration:
                                                      const BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color:
                                                            AppColors.secondary,
                                                      ),
                                                ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                _DeckSquareButton(
                                  icon: state.gridEnabled
                                      ? Icons.grid_on_rounded
                                      : Icons.grid_off_rounded,
                                  color: state.gridEnabled
                                      ? AppColors.electricTeal
                                      : AppColors.onPrimaryContainer,
                                  tooltip: l10n.toggleGrid,
                                  onTap: () =>
                                      context.read<ScannerCubit>().toggleGrid(),
                                ),
                              ],
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FullScreenCameraPreview extends StatelessWidget {
  const _FullScreenCameraPreview({required this.controller});

  final CameraController controller;

  @override
  Widget build(BuildContext context) {
    final previewSize = controller.value.previewSize;
    if (previewSize == null) {
      return Center(child: CameraPreview(controller));
    }

    final isPortrait =
        MediaQuery.orientationOf(context) == Orientation.portrait;
    final width = isPortrait ? previewSize.height : previewSize.width;
    final height = isPortrait ? previewSize.width : previewSize.height;

    return SizedBox.expand(
      child: FittedBox(
        fit: BoxFit.cover,
        clipBehavior: Clip.hardEdge,
        child: SizedBox(
          width: width,
          height: height,
          child: CameraPreview(controller),
        ),
      ),
    );
  }
}

class _CameraLoadingCard extends StatelessWidget {
  const _CameraLoadingCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterXl),
      decoration: BoxDecoration(
        color: AppColors.navySurface.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(AppRadii.xxl),
        border: Border.all(
          color: AppColors.electricTeal.withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 36,
            height: 36,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: AppColors.electricTeal,
            ),
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          Text(
            context.l10n.preparingCamera,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: AppColors.onPrimary),
          ),
        ],
      ),
    );
  }
}

class _CameraErrorCard extends StatelessWidget {
  const _CameraErrorCard({
    required this.message,
    required this.isPermissionDenied,
    required this.onRetry,
  });

  final String message;
  final bool isPermissionDenied;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 340),
      padding: const EdgeInsets.all(AppSpacing.gutterXl),
      decoration: BoxDecoration(
        color: AppColors.navySurface.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(AppRadii.xxl),
        border: Border.all(color: AppColors.error.withValues(alpha: 0.45)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.error.withValues(alpha: 0.16),
            ),
            child: Icon(
              isPermissionDenied
                  ? Icons.no_photography_rounded
                  : Icons.videocam_off_rounded,
              color: AppColors.error,
              size: 26,
            ),
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          Text(
            isPermissionDenied
                ? l10n.cameraAccessDenied
                : l10n.cameraInitFailed,
            style: textTheme.titleLarge?.copyWith(color: AppColors.onPrimary),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.gutterSm),
          Text(
            message,
            maxLines: 6,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.onPrimaryContainer,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          ElevatedButton.icon(
            onPressed: onRetry,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.electricTeal,
              foregroundColor: AppColors.onElectricTeal,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.gutterXl,
                vertical: AppSpacing.gutterMd,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadii.full),
              ),
            ),
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: Text(
              l10n.retryCamera,
              style: textTheme.labelLarge?.copyWith(
                color: AppColors.onElectricTeal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HudCircleButton extends StatelessWidget {
  const _HudCircleButton({
    required this.icon,
    required this.color,
    required this.onTap,
    this.tooltip,
  });

  final IconData icon;
  final Color color;
  final VoidCallback? onTap;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final button = GestureDetector(
      onTap: onTap,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 140),
        opacity: onTap != null ? 1.0 : 0.45,
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.navyDeep.withValues(alpha: 0.72),
            border: Border.all(
              color: AppColors.onPrimary.withValues(alpha: 0.20),
            ),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
      ),
    );
    if (tooltip == null) return button;
    return Tooltip(message: tooltip!, child: button);
  }
}

class _DeckSquareButton extends StatelessWidget {
  const _DeckSquareButton({
    required this.icon,
    required this.color,
    required this.onTap,
    this.tooltip,
  });

  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final button = GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: AppColors.navySurface.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(AppRadii.md),
          border: Border.all(
            color: AppColors.onPrimary.withValues(alpha: 0.20),
          ),
        ),
        child: Icon(icon, color: color, size: 24),
      ),
    );
    if (tooltip == null) return button;
    return Tooltip(message: tooltip!, child: button);
  }
}

class _CornerBracketsPainter extends CustomPainter {
  const _CornerBracketsPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.electricTeal
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    const len = 28.0;
    const r = 16.0;

    canvas.drawPath(
      Path()
        ..moveTo(0, len)
        ..lineTo(0, r)
        ..quadraticBezierTo(0, 0, r, 0)
        ..lineTo(len, 0),
      paint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(size.width - len, 0)
        ..lineTo(size.width - r, 0)
        ..quadraticBezierTo(size.width, 0, size.width, r)
        ..lineTo(size.width, len),
      paint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(0, size.height - len)
        ..lineTo(0, size.height - r)
        ..quadraticBezierTo(0, size.height, r, size.height)
        ..lineTo(len, size.height),
      paint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(size.width - len, size.height)
        ..lineTo(size.width - r, size.height)
        ..quadraticBezierTo(
          size.width,
          size.height,
          size.width,
          size.height - r,
        )
        ..lineTo(size.width, size.height - len),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
