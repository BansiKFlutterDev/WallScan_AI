import 'package:isar_community/isar.dart';

part 'app_settings_collection.g.dart';

@collection
class AppSettingsCollection {
  Id id = 1;

  late bool lidarAssist;
  late bool autoAlignGrid;
  late bool useMetricUnits;
  late String deviceId;
  late int deviceScanCount;
  late bool onboardingCompleted;
  late bool splashSeen;
  late DateTime lastScanResetAt;
}
