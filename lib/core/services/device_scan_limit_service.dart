import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:persistent_device_id/persistent_device_id.dart';

import '../../features/settings/data/models/app_settings_collection.dart';
import '../../features/settings/data/repositories/isar_settings_repository.dart';
import '../config/private_scan_config.dart';
import 'env_config.dart';

class QuotaSnapshot {
  const QuotaSnapshot({required this.count, required this.deviceId});

  final int count;
  final String deviceId;
}

abstract class DeviceQuotaStore {
  Future<QuotaSnapshot?> read();
  Future<void> write({required int count, required String deviceId});
}

class SecureDeviceQuotaStore implements DeviceQuotaStore {
  const SecureDeviceQuotaStore({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  static const String _countKey = 'wallscan.quota.count';
  static const String _deviceIdKey = 'wallscan.quota.deviceId';

  final FlutterSecureStorage _storage;

  @override
  Future<QuotaSnapshot?> read() async {
    try {
      final countRaw = await _storage.read(key: _countKey);
      final deviceIdRaw = await _storage.read(key: _deviceIdKey);
      final count = int.tryParse(countRaw ?? '');
      if (count == null) return null;
      return QuotaSnapshot(count: count, deviceId: deviceIdRaw ?? '');
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> write({required int count, required String deviceId}) async {
    try {
      await _storage.write(key: _countKey, value: count.toString());
      await _storage.write(key: _deviceIdKey, value: deviceId);
    } catch (_) {
    }
  }
}

class DeviceScanLimitService {
  DeviceScanLimitService({
    SettingsRepository? settingsRepository,
    DeviceQuotaStore? quotaStore,
    Future<String?> Function()? deviceIdFetcher,
  }) : _settingsRepository = settingsRepository ?? SettingsRepository(),
       _quotaStore = quotaStore ?? const SecureDeviceQuotaStore(),
       _deviceIdFetcher = deviceIdFetcher ?? PersistentDeviceId.getDeviceId;

  final SettingsRepository _settingsRepository;
  final DeviceQuotaStore _quotaStore;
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
    }
    return 'local-device';
  }

  Future<AppSettingsCollection> _syncedSettings() async {
    final settings = await _settingsRepository.loadSettings();
    final snapshot = await _quotaStore.read();

    if (snapshot == null) {
      if (settings.deviceScanCount > 0) {
        final deviceId = settings.deviceId.isNotEmpty
            ? settings.deviceId
            : await getDeviceId();
        await _quotaStore.write(
          count: settings.deviceScanCount,
          deviceId: deviceId,
        );
        settings.deviceId = deviceId;
      }
      return settings;
    }

    if (snapshot.count > settings.deviceScanCount) {
      settings.deviceScanCount = snapshot.count;
      settings.deviceId = snapshot.deviceId.isNotEmpty
          ? snapshot.deviceId
          : await getDeviceId();
      await _settingsRepository.saveSettings(settings);
    } else if (settings.deviceScanCount > snapshot.count) {
      final deviceId = settings.deviceId.isNotEmpty
          ? settings.deviceId
          : await getDeviceId();
      await _quotaStore.write(
        count: settings.deviceScanCount,
        deviceId: deviceId,
      );
      settings.deviceId = deviceId;
    }

    return settings;
  }

  Future<int> getUsedScans() async {
    final settings = await _syncedSettings();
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
    final settings = await _syncedSettings();
    final deviceId = settings.deviceId.isNotEmpty
        ? settings.deviceId
        : await getDeviceId();
    final nextCount = settings.deviceScanCount + 1;
    settings.deviceId = deviceId;
    settings.deviceScanCount = nextCount;
    await _settingsRepository.saveSettings(settings);
    await _quotaStore.write(count: nextCount, deviceId: deviceId);
  }
}
