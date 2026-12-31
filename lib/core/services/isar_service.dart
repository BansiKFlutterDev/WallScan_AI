import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/scan_result/data/models/wall_scan_collection.dart';
import '../../features/settings/data/models/app_settings_collection.dart';

/// Manages the local Isar database instance for offline-first persistence.
class IsarService {
  IsarService._();

  static final IsarService instance = IsarService._();

  Isar? _isar;

  Future<Isar> get db async {
    if (_isar != null && _isar!.isOpen) {
      return _isar!;
    }
    final dir = await getApplicationDocumentsDirectory();
    _isar = await Isar.open(
      [WallScanCollectionSchema, AppSettingsCollectionSchema],
      directory: dir.path,
      name: 'wallscan_ai_db',
    );
    return _isar!;
  }
}
