import '../../../../core/services/isar_service.dart';
import '../models/app_settings_collection.dart';

class SettingsRepository {
  SettingsRepository({IsarService? isarService})
    : _isarService = isarService ?? IsarService.instance;

  final IsarService _isarService;

  Future<AppSettingsCollection> loadSettings() async {
    final isar = await _isarService.db;
    final existing = await isar.appSettingsCollections.get(1);
    if (existing != null) return existing;

    final defaults = AppSettingsCollection()
      ..id = 1
      ..lidarAssist = true
      ..autoAlignGrid = false
      ..useMetricUnits = true
      ..deviceId = ''
      ..deviceScanCount = 0
      ..onboardingCompleted = false
      ..splashSeen = false
      ..lastScanResetAt = DateTime.fromMillisecondsSinceEpoch(0);
    await isar.writeTxn(() async {
      await isar.appSettingsCollections.put(defaults);
    });
    return defaults;
  }

  Future<void> saveSettings(AppSettingsCollection settings) async {
    final isar = await _isarService.db;
    settings.id = 1;
    await isar.writeTxn(() async {
      await isar.appSettingsCollections.put(settings);
    });
  }

  Future<bool> hasCompletedOnboarding() async {
    final settings = await loadSettings();
    return settings.onboardingCompleted;
  }

  Future<void> markOnboardingCompleted() async {
    final settings = await loadSettings();
    if (settings.onboardingCompleted) return;
    settings.onboardingCompleted = true;
    await saveSettings(settings);
  }

  Future<bool> hasSeenSplash() async {
    final settings = await loadSettings();
    return settings.splashSeen;
  }

  Future<void> markSplashSeen() async {
    final settings = await loadSettings();
    if (settings.splashSeen) return;
    settings.splashSeen = true;
    await saveSettings(settings);
  }
}
