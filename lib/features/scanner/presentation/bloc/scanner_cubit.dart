import 'package:equatable/equatable.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/services/local_image_storage_service.dart';

class ScannerPreviewArgs extends Equatable {
  const ScannerPreviewArgs({
    this.imagePath,
    this.sampleVariant = 0,
    this.wallLocation = 'Living Room · North Wall',
    this.scanMode = 'Standard AI',
    this.rotationTurns = 0,
  });

  final String? imagePath;
  final int sampleVariant;
  final String wallLocation;
  final String scanMode;
  final int rotationTurns;

  ScannerPreviewArgs copyWith({
    String? imagePath,
    int? sampleVariant,
    String? wallLocation,
    String? scanMode,
    int? rotationTurns,
  }) {
    return ScannerPreviewArgs(
      imagePath: imagePath ?? this.imagePath,
      sampleVariant: sampleVariant ?? this.sampleVariant,
      wallLocation: wallLocation ?? this.wallLocation,
      scanMode: scanMode ?? this.scanMode,
      rotationTurns: rotationTurns ?? this.rotationTurns,
    );
  }

  @override
  List<Object?> get props => [
    imagePath,
    sampleVariant,
    wallLocation,
    scanMode,
    rotationTurns,
  ];
}

class ScannerState extends Equatable {
  const ScannerState({
    this.selectedMode = 'Standard AI',
    this.flashEnabled = false,
    this.gridEnabled = true,
    this.isCapturing = false,
    this.rotationTurns = 0,
    this.errorMessage,
    this.isCameraReady = false,
    this.isInitializingCamera = false,
    this.isPermissionDenied = false,
    this.cameraErrorMessage,
    this.canSwitchCamera = false,
    this.isFrontCamera = false,
  });

  final String selectedMode;
  final bool flashEnabled;
  final bool gridEnabled;
  final bool isCapturing;
  final int rotationTurns;
  final String? errorMessage;
  final bool isCameraReady;
  final bool isInitializingCamera;
  final bool isPermissionDenied;
  final String? cameraErrorMessage;
  final bool canSwitchCamera;
  final bool isFrontCamera;

  ScannerState copyWith({
    String? selectedMode,
    bool? flashEnabled,
    bool? gridEnabled,
    bool? isCapturing,
    int? rotationTurns,
    String? errorMessage,
    bool clearError = false,
    bool? isCameraReady,
    bool? isInitializingCamera,
    bool? isPermissionDenied,
    String? cameraErrorMessage,
    bool clearCameraError = false,
    bool? canSwitchCamera,
    bool? isFrontCamera,
  }) {
    return ScannerState(
      selectedMode: selectedMode ?? this.selectedMode,
      flashEnabled: flashEnabled ?? this.flashEnabled,
      gridEnabled: gridEnabled ?? this.gridEnabled,
      isCapturing: isCapturing ?? this.isCapturing,
      rotationTurns: rotationTurns ?? this.rotationTurns,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      isCameraReady: isCameraReady ?? this.isCameraReady,
      isInitializingCamera: isInitializingCamera ?? this.isInitializingCamera,
      isPermissionDenied: isPermissionDenied ?? this.isPermissionDenied,
      cameraErrorMessage: clearCameraError
          ? null
          : (cameraErrorMessage ?? this.cameraErrorMessage),
      canSwitchCamera: canSwitchCamera ?? this.canSwitchCamera,
      isFrontCamera: isFrontCamera ?? this.isFrontCamera,
    );
  }

  @override
  List<Object?> get props => [
    selectedMode,
    flashEnabled,
    gridEnabled,
    isCapturing,
    rotationTurns,
    errorMessage,
    isCameraReady,
    isInitializingCamera,
    isPermissionDenied,
    cameraErrorMessage,
    canSwitchCamera,
    isFrontCamera,
  ];
}

class ScannerCubit extends Cubit<ScannerState> {
  ScannerCubit({
    ImagePicker? imagePicker,
    LocalImageStorageService? imageStorageService,
  }) : _imagePicker = imagePicker ?? ImagePicker(),
       _imageStorageService =
           imageStorageService ?? const LocalImageStorageService(),
       super(const ScannerState());

  final ImagePicker _imagePicker;
  final LocalImageStorageService _imageStorageService;

  void setMode(String mode) {
    emit(state.copyWith(selectedMode: mode, clearError: true));
  }

  void setFlashEnabled(bool enabled) {
    emit(state.copyWith(flashEnabled: enabled));
  }

  void toggleFlash() {
    emit(state.copyWith(flashEnabled: !state.flashEnabled));
  }

  void toggleGrid() {
    emit(state.copyWith(gridEnabled: !state.gridEnabled));
  }

  void rotatePreview() {
    emit(state.copyWith(rotationTurns: (state.rotationTurns + 1) % 4));
  }

  void clearError() {
    emit(state.copyWith(clearError: true));
  }

  void setError(String message) {
    emit(state.copyWith(errorMessage: message, isCapturing: false));
  }

  void setCapturing(bool isCapturing) {
    emit(state.copyWith(isCapturing: isCapturing, clearError: isCapturing));
  }

  void setCameraInitializing() {
    emit(
      state.copyWith(
        isInitializingCamera: true,
        isCameraReady: false,
        isPermissionDenied: false,
        clearCameraError: true,
      ),
    );
  }

  void setCameraReady({
    required bool canSwitchCamera,
    required bool isFrontCamera,
    bool? flashEnabled,
  }) {
    emit(
      state.copyWith(
        isInitializingCamera: false,
        isCameraReady: true,
        isPermissionDenied: false,
        clearCameraError: true,
        canSwitchCamera: canSwitchCamera,
        isFrontCamera: isFrontCamera,
        flashEnabled: flashEnabled ?? state.flashEnabled,
      ),
    );
  }

  void setCameraError({
    required String message,
    bool isPermissionDenied = false,
  }) {
    emit(
      state.copyWith(
        isInitializingCamera: false,
        isCameraReady: false,
        isPermissionDenied: isPermissionDenied,
        cameraErrorMessage: message,
      ),
    );
  }

  void setCameraDisposed() {
    emit(state.copyWith(isCameraReady: false, isInitializingCamera: false));
  }

  Future<String?> persistCapturedImage(String rawFilePath) async {
    emit(state.copyWith(isCapturing: true, clearError: true));
    try {
      final persistedPath = await _imageStorageService.persistImage(
        rawFilePath,
      );
      if (isClosed) return null;
      emit(state.copyWith(isCapturing: false));
      return persistedPath;
    } catch (_) {
      if (isClosed) return null;
      emit(
        state.copyWith(
          isCapturing: false,
          errorMessage: 'Unable to save captured photo. Please try again.',
        ),
      );
      return null;
    }
  }

  Future<String?> pickImage(ImageSource source) async {
    emit(state.copyWith(isCapturing: true, clearError: true));
    try {
      final file = await _imagePicker.pickImage(
        source: source,
        imageQuality: 90,
      );
      if (isClosed) return null;
      if (file == null) {
        emit(state.copyWith(isCapturing: false));
        return null;
      }
      final persistedPath = await _imageStorageService.persistImage(file.path);
      if (isClosed) return null;
      emit(state.copyWith(isCapturing: false));
      return persistedPath;
    } on PlatformException catch (e) {
      if (isClosed) return null;
      final isDenied =
          e.code.contains('access_denied') ||
          e.code.contains('permission') ||
          e.code.contains('camera_access_denied') ||
          e.code.contains('photo_access_denied');
      emit(
        state.copyWith(
          isCapturing: false,
          errorMessage: isDenied
              ? 'Permission denied. Please enable camera/gallery access in device settings.'
              : 'Unable to access ${source == ImageSource.camera ? 'camera' : 'gallery'}: ${e.message ?? e.code}',
        ),
      );
      return null;
    } catch (e) {
      if (isClosed) return null;
      emit(
        state.copyWith(
          isCapturing: false,
          errorMessage:
              'Unable to load image. You can still test with a sample wall.',
        ),
      );
      return null;
    }
  }
}
