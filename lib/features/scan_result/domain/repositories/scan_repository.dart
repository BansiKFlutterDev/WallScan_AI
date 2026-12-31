import '../entities/wall_scan.dart';

/// Domain repository contract for persistent local wall inspection records.
abstract class ScanRepository {
  Future<List<WallScan>> getScanHistory();
  Stream<List<WallScan>> watchScanHistory();
  Future<void> saveScan(WallScan scan);
  Future<void> updateScan(WallScan scan);
  Future<void> deleteScan(String scanId);
  Future<void> clearAllScans();
}
