import 'package:isar_community/isar.dart';

import '../../../../core/services/isar_service.dart';
import '../../../../core/services/local_image_storage_service.dart';
import '../../domain/entities/wall_scan.dart';
import '../../domain/repositories/scan_repository.dart';
import '../models/wall_scan_collection.dart';

/// Isar-backed implementation of [ScanRepository] for offline-first persistence.
class IsarScanRepository implements ScanRepository {
  IsarScanRepository({
    IsarService? isarService,
    LocalImageStorageService? imageStorageService,
  }) : _isarService = isarService ?? IsarService.instance,
       _imageStorageService =
           imageStorageService ?? const LocalImageStorageService();

  final IsarService _isarService;
  final LocalImageStorageService _imageStorageService;

  @override
  Future<List<WallScan>> getScanHistory() async {
    final isar = await _isarService.db;
    final items = await isar.wallScanCollections
        .where()
        .sortByCreatedAtDesc()
        .findAll();
    return items.map((e) => e.toDomain()).toList();
  }

  @override
  Stream<List<WallScan>> watchScanHistory() async* {
    final isar = await _isarService.db;
    yield* isar.wallScanCollections
        .where()
        .sortByCreatedAtDesc()
        .watch(fireImmediately: true)
        .map((items) => items.map((e) => e.toDomain()).toList());
  }

  @override
  Future<void> saveScan(WallScan scan) async {
    final isar = await _isarService.db;
    final model = WallScanCollection.fromDomain(scan);
    await isar.writeTxn(() async {
      await isar.wallScanCollections.put(model);
    });
  }

  @override
  Future<void> updateScan(WallScan scan) async {
    await saveScan(scan);
  }

  @override
  Future<void> deleteScan(String scanId) async {
    final isar = await _isarService.db;
    final existing = await isar.wallScanCollections
        .filter()
        .scanIdEqualTo(scanId)
        .findFirst();
    if (existing != null) {
      await _imageStorageService.deleteImageIfExists(existing.imagePath);
      await isar.writeTxn(() async {
        await isar.wallScanCollections.delete(existing.isarId);
      });
    }
  }

  @override
  Future<void> clearAllScans() async {
    final isar = await _isarService.db;
    final all = await isar.wallScanCollections.where().findAll();
    for (final item in all) {
      await _imageStorageService.deleteImageIfExists(item.imagePath);
    }
    await isar.writeTxn(() async {
      await isar.wallScanCollections.clear();
    });
  }
}
