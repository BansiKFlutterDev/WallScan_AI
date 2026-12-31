import 'package:persistent_device_id/persistent_device_id.dart';

import '../../features/settings/data/repositories/isar_settings_repository.dart';
import '../config/private_scan_config.dart';
import 'env_config.dart';

/// Enforces a total scan limit per device using `persistent_device_id`
/// and local Isar persistence.
///
/// The limit is configured via `.env` (`MAX_DEVICE_SCANS=5`) or `--dart-define`,
/// keeping the configuration out of committed source code.
class DeviceScanLimitService {
  DeviceScanLimitService({
    SettingsRepository? settingsRepository,
    Future<String?> Function()? deviceIdFetcher,
  }) : _settingsRepository = settingsRepository ?? SettingsRepository(),
       _deviceIdFetcher = deviceIdFetcher ?? PersistentDeviceId.getDeviceId;

  final SettingsRepository _settingsRepository;
  final Future<String?> Function() _deviceIdFetcher;

  static int get maxScans {
    const defined = int.fromEnvironment('MAX_DEVICE_SCANS', defaultValue: 0);
    if (defined > 0) return defined;
    return EnvConfig.getInt(
      'MAX_DEVICE_SCANS',
      fallback: PrivateScanConfig.maxDeviceScans,
    );
  }

  Future<String> getDeviceId() async {
    try {
      final id = await _deviceIdFetcher();
      if (id != null && id.trim().isNotEmpty) {
        return id.trim();
      }
    } catch (_) {
      // Fallback safely on unsupported platforms/tests.
    }
    return 'local-device';
  }

  Future<int> getUsedScans() async {
    final settings = await _settingsRepository.loadSettings();
    return settings.deviceScanCount;
  }

  Future<int> getRemainingScans() async {
    final used = await getUsedScans();
    final remaining = maxScans - used;
    return remaining < 0 ? 0 : remaining;
  }

  Future<bool> canScan() async {
    final used = await getUsedScans();
    return used < maxScans;
  }

  Future<void> recordCompletedScan() async {
    final deviceId = await getDeviceId();
    final settings = await _settingsRepository.loadSettings();
    settings.deviceId = deviceId;
    settings.deviceScanCount = settings.deviceScanCount + 1;
    await _settingsRepository.saveSettings(settings);
  }
}
