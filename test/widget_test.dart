import 'package:flutter_test/flutter_test.dart';
import 'package:wallscan_ai/core/services/device_scan_limit_service.dart';
import 'package:wallscan_ai/core/services/local_image_storage_service.dart';
import 'package:wallscan_ai/features/analysis/data/services/gemini_wall_analysis_service.dart';
import 'package:wallscan_ai/features/analysis/domain/exceptions/analysis_exceptions.dart';
import 'package:wallscan_ai/features/analysis/domain/services/wall_analysis_service.dart';
import 'package:wallscan_ai/features/analysis/presentation/bloc/analysis_cubit.dart';
import 'package:wallscan_ai/features/scan_history/presentation/bloc/scan_history_cubit.dart';
import 'package:wallscan_ai/features/scan_result/domain/entities/wall_issue.dart';
import 'package:wallscan_ai/features/scan_result/domain/entities/wall_scan.dart';
import 'package:wallscan_ai/features/scan_result/domain/repositories/scan_repository.dart';
import 'package:wallscan_ai/features/scan_result/presentation/bloc/scan_result_cubit.dart';
import 'package:wallscan_ai/features/scanner/presentation/bloc/scanner_cubit.dart';
import 'package:wallscan_ai/features/settings/data/models/app_settings_collection.dart';
import 'package:wallscan_ai/features/settings/data/repositories/isar_settings_repository.dart';
import 'package:wallscan_ai/main.dart';

class _FakeImageStorageService extends LocalImageStorageService {
  const _FakeImageStorageService({this.shouldFail = false});

  final bool shouldFail;

  @override
  Future<String> persistImage(String sourcePath) async {
    if (shouldFail) {
      throw Exception('Disk write failed');
    }
    return '/persisted/$sourcePath';
  }
}

class _InMemoryScanRepository implements ScanRepository {
  final List<WallScan> _items = [];

  @override
  Future<void> clearAllScans() async => _items.clear();

  @override
  Future<void> deleteScan(String scanId) async {
    _items.removeWhere((s) => s.id == scanId);
  }

  @override
  Future<List<WallScan>> getScanHistory() async => List.unmodifiable(_items);

  @override
  Future<void> saveScan(WallScan scan) async {
    _items.removeWhere((s) => s.id == scan.id);
    _items.add(scan);
  }

  @override
  Future<void> updateScan(WallScan scan) async => saveScan(scan);

  @override
  Stream<List<WallScan>> watchScanHistory() =>
      Stream.value(List.unmodifiable(_items));
}

class _LimitReachedAnalysisService implements WallAnalysisService {
  @override
  Future<WallScan> analyzeWallSurface({
    required String imagePath,
    required String wallLocation,
    required String scanMode,
    int rotationTurns = 0,
    String languageCode = 'en',
    AnalysisProgressCallback? onProgress,
  }) async {
    throw const AnalysisLimitReachedException();
  }

  @override
  void dispose() {}
}

class _FakeDeviceScanLimitService extends DeviceScanLimitService {
  _FakeDeviceScanLimitService({this.used = 0, this.limit = 5});

  int used;
  final int limit;

  @override
  Future<int> getUsedScans() async => used;

  @override
  Future<int> getRemainingScans() async => (limit - used).clamp(0, limit);

  @override
  Future<bool> canScan() async => used < limit;

  @override
  Future<void> recordCompletedScan() async {
    used++;
  }
}

class _InMemorySettingsRepository extends SettingsRepository {
  _InMemorySettingsRepository(this.settings);

  AppSettingsCollection settings;

  @override
  Future<AppSettingsCollection> loadSettings() async => settings;

  @override
  Future<void> saveSettings(AppSettingsCollection value) async {
    settings = value;
  }
}

class _FakeQuotaStore implements DeviceQuotaStore {
  QuotaSnapshot? snapshot;

  @override
  Future<QuotaSnapshot?> read() async => snapshot;

  @override
  Future<void> write({required int count, required String deviceId}) async {
    snapshot = QuotaSnapshot(count: count, deviceId: deviceId);
  }
}

AppSettingsCollection _settingsWith({
  required int scanCount,
  required DateTime resetAt,
}) {
  return AppSettingsCollection()
    ..id = 1
    ..lidarAssist = true
    ..autoAlignGrid = false
    ..useMetricUnits = true
    ..deviceId = 'test-device'
    ..deviceScanCount = scanCount
    ..onboardingCompleted = false
    ..lastScanResetAt = resetAt;
}

void main() {
  test('GeminiWallAnalysisService parses all 5 visible defect types', () {
    const sampleJson = '''
    ```json
    {
      "issues": [
        {
          "type": "spalling",
          "severity": "high",
          "confidence": 0.91,
          "box_2d": [200, 150, 700, 850],
          "summary": "Coating flaking off concrete surface.",
          "probable_cause": "Surface coating delamination.",
          "repair_steps": ["Remove loose flakes", "Clean and prime"]
        },
        {
          "type": "dampness",
          "severity": "moderate",
          "confidence": 0.84,
          "box_2d": [100, 100, 500, 600],
          "summary": "Darkened moisture patch visible on plaster wall.",
          "probable_cause": "Visible surface moisture staining.",
          "repair_steps": ["Monitor patch size", "Improve ventilation"]
        },
        {
          "type": "mold",
          "severity": "high",
          "confidence": 0.88,
          "box_2d": [300, 400, 800, 900],
          "summary": "Dark mold spots on visible corner surface.",
          "probable_cause": "Persistent surface moisture and low airflow.",
          "repair_steps": ["Wear mask and gloves", "Address moisture source"]
        }
      ]
    }
    ```
    ''';

    final issues = GeminiWallAnalysisService.parseIssuesFromResponse(
      sampleJson,
    );
    expect(issues.length, 3);
    expect(issues[0].type, IssueType.peelingPaint);
    expect(issues[0].severity, IssueSeverity.high);
    expect(issues[0].confidence, closeTo(91.0, 0.1));
    expect(issues[0].bboxLeft, closeTo(0.15, 0.001));
    expect(issues[0].bboxTop, closeTo(0.20, 0.001));
    expect(issues[0].bboxRight, closeTo(0.85, 0.001));
    expect(issues[0].bboxBottom, closeTo(0.70, 0.001));
    expect(issues[1].type, IssueType.dampness);
    expect(issues[2].type, IssueType.mold);
  });

  test('AnalysisCubit sets isLimitReached when daily quota is exceeded', () async {
    final cubit = AnalysisCubit(
      analysisService: _LimitReachedAnalysisService(),
      scanLimitService: _FakeDeviceScanLimitService(),
    );

    await cubit.runAnalysis(
      imagePath: 'wall.jpg',
      wallLocation: 'Living Room · North Wall',
      scanMode: 'Standard',
    );

    expect(cubit.state.isLimitReached, isTrue);
    expect(cubit.state.errorMessage, isNotNull);
    await cubit.close();
  });

  test('AnalysisCubit does not consume quota when analysis fails', () async {
    final limitService = _FakeDeviceScanLimitService(used: 0, limit: 5);
    final cubit = AnalysisCubit(
      analysisService: _LimitReachedAnalysisService(),
      scanLimitService: limitService,
    );

    await cubit.runAnalysis(
      imagePath: 'wall.jpg',
      wallLocation: 'Living Room · North Wall',
      scanMode: 'Standard',
    );

    expect(await limitService.getUsedScans(), 0);
    await cubit.close();
  });

  test(
    'ScanResultCubit and ScanHistoryCubit manage scan storage and filters',
    () async {
      final repo = _InMemoryScanRepository();
      const scan = WallScan(
        id: 'scan-test-1',
        scanCode: 'SCAN #WS-1001 · DEC 29',
        roomName: 'Living Room',
        wallLabel: 'North Wall',
        timestampLabel: 'DEC 29 · 10:00',
        conditionScore: 82,
        condition: ScanCondition.attentionNeeded,
        areaSqMeters: 0.0,
        confidence: 80.0,
        summaryText: 'Crack',
        badgeText: '1 Area',
        sampleVariant: 0,
        issues: [
          WallIssue(
            id: 'iss-1',
            markerNumber: 1,
            type: IssueType.crack,
            title: 'Visible Surface Crack',
            shortLabel: 'Crack',
            severity: IssueSeverity.high,
            summary: 'Crack detected',
            dimensions: '~6.2% frame area',
            confidence: 80.0,
            substrateLayer: 'Visible Surface',
            orientation: 'Center',
            actionWindow: 'Inspect Promptly',
            probableCause: 'Visible linear discontinuity',
            repairSteps: ['Track crack width over time'],
          ),
        ],
        isSampleDemo: false,
      );

      final resultCubit = ScanResultCubit(
        initialScan: scan,
        scanRepository: repo,
      );
      await resultCubit.saveScan();
      expect(resultCubit.state.scan.isSaved, isTrue);

      final historyCubit = ScanHistoryCubit(scanRepository: repo)
        ..startWatching();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      final loaded = historyCubit.state as ScanHistoryLoaded;
      expect(loaded.filteredScans.length, 1);

      historyCubit.setFilter(HistoryFilter.cracks);
      expect((historyCubit.state as ScanHistoryLoaded).filteredScans.length, 1);

      historyCubit.setFilter(HistoryFilter.spalling);
      expect((historyCubit.state as ScanHistoryLoaded).filteredScans.length, 0);

      await resultCubit.close();
      await historyCubit.close();
    },
  );

  test('AnalysisCubit blocks analysis once 5 device scans are used', () async {
    final limitService = _FakeDeviceScanLimitService(used: 5, limit: 5);
    final cubit = AnalysisCubit(
      analysisService: _LimitReachedAnalysisService(),
      scanLimitService: limitService,
    );

    await cubit.runAnalysis(
      imagePath: 'wall.jpg',
      wallLocation: 'Living Room · North Wall',
      scanMode: 'Standard',
    );

    expect(cubit.state.isLimitReached, isTrue);
    expect(await limitService.canScan(), isFalse);
    expect(await limitService.getRemainingScans(), 0);
    await cubit.close();
  });

  test('ScannerCubit manages camera states and persists captured photos', () async {
    final cubit = ScannerCubit(
      imageStorageService: const _FakeImageStorageService(),
    );

    cubit.setCameraInitializing();
    expect(cubit.state.isInitializingCamera, isTrue);
    expect(cubit.state.isCameraReady, isFalse);

    cubit.setCameraReady(
      canSwitchCamera: true,
      isFrontCamera: false,
      flashEnabled: false,
    );
    expect(cubit.state.isCameraReady, isTrue);
    expect(cubit.state.isInitializingCamera, isFalse);
    expect(cubit.state.canSwitchCamera, isTrue);
    expect(cubit.state.isFrontCamera, isFalse);

    final persisted = await cubit.persistCapturedImage('capture_1.jpg');
    expect(persisted, '/persisted/capture_1.jpg');
    expect(cubit.state.isCapturing, isFalse);
    expect(cubit.state.errorMessage, isNull);

    cubit.setCameraError(
      message: 'Permission denied',
      isPermissionDenied: true,
    );
    expect(cubit.state.isCameraReady, isFalse);
    expect(cubit.state.isPermissionDenied, isTrue);
    expect(cubit.state.cameraErrorMessage, 'Permission denied');

    cubit.setCameraDisposed();
    expect(cubit.state.isCameraReady, isFalse);

    await cubit.close();
  });

  test('ScannerCubit reports error when captured photo fails to persist', () async {
    final cubit = ScannerCubit(
      imageStorageService: const _FakeImageStorageService(shouldFail: true),
    );

    final persisted = await cubit.persistCapturedImage('capture_fail.jpg');
    expect(persisted, isNull);
    expect(cubit.state.isCapturing, isFalse);
    expect(cubit.state.errorMessage, isNotNull);

    await cubit.close();
  });

  test('Device scan limit never resets once 5 scans are used', () async {
    final exhaustedDevice = _settingsWith(
      scanCount: 5,
      resetAt: DateTime.now().subtract(const Duration(days: 30)),
    );
    final repo = _InMemorySettingsRepository(exhaustedDevice);
    final quotaStore = _FakeQuotaStore()
      ..snapshot = const QuotaSnapshot(count: 5, deviceId: 'test-device');
    final service = DeviceScanLimitService(
      settingsRepository: repo,
      quotaStore: quotaStore,
      deviceIdFetcher: () async => 'test-device',
    );

    expect(await service.canScan(), isFalse);
    expect(await service.getUsedScans(), 5);
    expect(await service.getRemainingScans(), 0);
  });

  test('Device scan limit restores an exhausted quota after reinstall', () async {
    final freshInstall = _settingsWith(
      scanCount: 0,
      resetAt: DateTime.now(),
    );
    final repo = _InMemorySettingsRepository(freshInstall);
    final quotaStore = _FakeQuotaStore()
      ..snapshot = const QuotaSnapshot(count: 5, deviceId: 'test-device');
    final service = DeviceScanLimitService(
      settingsRepository: repo,
      quotaStore: quotaStore,
      deviceIdFetcher: () async => 'test-device',
    );

    expect(await service.getUsedScans(), 5);
    expect(await service.canScan(), isFalse);
    expect(freshInstall.deviceScanCount, 5);
  });

  test('Device scan limit counts successful scans into durable storage', () async {
    final settings = _settingsWith(
      scanCount: 0,
      resetAt: DateTime.now(),
    );
    final repo = _InMemorySettingsRepository(settings);
    final quotaStore = _FakeQuotaStore();
    final service = DeviceScanLimitService(
      settingsRepository: repo,
      quotaStore: quotaStore,
      deviceIdFetcher: () async => 'test-device',
    );

    expect(await service.canScan(), isTrue);
    await service.recordCompletedScan();

    expect(await service.getUsedScans(), 1);
    expect(await service.getRemainingScans(), 4);
    expect(settings.deviceScanCount, 1);
    expect(quotaStore.snapshot?.count, 1);
    expect(quotaStore.snapshot?.deviceId, 'test-device');
  });

  testWidgets('WallScanApp renders Splash and navigates to Onboarding', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WallScanApp());
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('Initialize Studio'), findsOneWidget);
    await tester.tap(find.text('Initialize Studio'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Skip'), findsOneWidget);
  });
}
