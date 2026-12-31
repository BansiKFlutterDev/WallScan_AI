import 'package:isar_community/isar.dart';

import '../../domain/entities/wall_issue.dart';
import '../../domain/entities/wall_scan.dart';

part 'wall_scan_collection.g.dart';

@collection
class WallScanCollection {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String scanId;

  late String scanCode;
  late String roomName;
  late String wallLabel;
  late String timestampLabel;

  @Index()
  late DateTime createdAt;

  late int conditionScore;

  @Enumerated(EnumType.name)
  late ScanCondition condition;

  late double areaSqMeters;
  late double confidence;
  late String summaryText;
  late String badgeText;
  late int sampleVariant;
  String? imagePath;
  late bool isSampleDemo;

  late List<WallIssueEmbedded> issues;

  WallScan toDomain() {
    return WallScan(
      id: scanId,
      scanCode: scanCode,
      roomName: roomName,
      wallLabel: wallLabel,
      timestampLabel: timestampLabel,
      createdAt: createdAt,
      conditionScore: conditionScore,
      condition: condition,
      areaSqMeters: areaSqMeters,
      confidence: confidence,
      summaryText: summaryText,
      badgeText: badgeText,
      sampleVariant: sampleVariant,
      imagePath: imagePath,
      isSampleDemo: isSampleDemo,
      isSaved: true,
      issues: issues.map((e) => e.toDomain()).toList(),
    );
  }

  static WallScanCollection fromDomain(WallScan scan) {
    return WallScanCollection()
      ..scanId = scan.id
      ..scanCode = scan.scanCode
      ..roomName = scan.roomName
      ..wallLabel = scan.wallLabel
      ..timestampLabel = scan.timestampLabel
      ..createdAt = scan.createdAt ?? DateTime.now()
      ..conditionScore = scan.conditionScore
      ..condition = scan.condition
      ..areaSqMeters = scan.areaSqMeters
      ..confidence = scan.confidence
      ..summaryText = scan.summaryText
      ..badgeText = scan.badgeText
      ..sampleVariant = scan.sampleVariant
      ..imagePath = scan.imagePath
      ..isSampleDemo = scan.isSampleDemo
      ..issues = scan.issues.map(WallIssueEmbedded.fromDomain).toList();
  }
}

@embedded
class WallIssueEmbedded {
  late String id;
  late int markerNumber;

  @Enumerated(EnumType.name)
  late IssueType type;

  late String title;
  late String shortLabel;

  @Enumerated(EnumType.name)
  late IssueSeverity severity;

  late String summary;
  late String dimensions;
  late double confidence;
  late String substrateLayer;
  late String orientation;
  late String actionWindow;
  late String probableCause;
  late List<String> repairSteps;
  double? bboxLeft;
  double? bboxTop;
  double? bboxRight;
  double? bboxBottom;
  late bool isResolved;

  WallIssue toDomain() {
    return WallIssue(
      id: id,
      markerNumber: markerNumber,
      type: type,
      title: title,
      shortLabel: shortLabel,
      severity: severity,
      summary: summary,
      dimensions: dimensions,
      confidence: confidence,
      substrateLayer: substrateLayer,
      orientation: orientation,
      actionWindow: actionWindow,
      probableCause: probableCause,
      repairSteps: repairSteps,
      bboxLeft: bboxLeft,
      bboxTop: bboxTop,
      bboxRight: bboxRight,
      bboxBottom: bboxBottom,
      isResolved: isResolved,
    );
  }

  static WallIssueEmbedded fromDomain(WallIssue issue) {
    return WallIssueEmbedded()
      ..id = issue.id
      ..markerNumber = issue.markerNumber
      ..type = issue.type
      ..title = issue.title
      ..shortLabel = issue.shortLabel
      ..severity = issue.severity
      ..summary = issue.summary
      ..dimensions = issue.dimensions
      ..confidence = issue.confidence
      ..substrateLayer = issue.substrateLayer
      ..orientation = issue.orientation
      ..actionWindow = issue.actionWindow
      ..probableCause = issue.probableCause
      ..repairSteps = List<String>.from(issue.repairSteps)
      ..bboxLeft = issue.bboxLeft
      ..bboxTop = issue.bboxTop
      ..bboxRight = issue.bboxRight
      ..bboxBottom = issue.bboxBottom
      ..isResolved = issue.isResolved;
  }
}
