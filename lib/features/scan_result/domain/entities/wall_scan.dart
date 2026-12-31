import 'package:equatable/equatable.dart';

import 'wall_issue.dart';

enum ScanCondition { attentionNeeded, monitor, clear }

class WallScan extends Equatable {
  const WallScan({
    required this.id,
    required this.scanCode,
    required this.roomName,
    required this.wallLabel,
    required this.timestampLabel,
    required this.conditionScore,
    required this.condition,
    required this.areaSqMeters,
    required this.confidence,
    required this.summaryText,
    required this.badgeText,
    required this.sampleVariant,
    required this.issues,
    this.createdAt,
    this.imagePath,
    this.isSampleDemo = true,
    this.isSaved = false,
  });

  final String id;
  final String scanCode;
  final String roomName;
  final String wallLabel;
  final String timestampLabel;
  final DateTime? createdAt;
  final int conditionScore;
  final ScanCondition condition;
  final double areaSqMeters;
  final double confidence;
  final String summaryText;
  final String badgeText;
  final int sampleVariant;
  final List<WallIssue> issues;
  final String? imagePath;
  final bool isSampleDemo;
  final bool isSaved;

  int get highCount =>
      issues.where((i) => i.severity == IssueSeverity.high).length;

  int get moderateCount =>
      issues.where((i) => i.severity == IssueSeverity.moderate).length;

  WallScan copyWith({
    List<WallIssue>? issues,
    String? imagePath,
    bool? isSaved,
    DateTime? createdAt,
  }) {
    return WallScan(
      id: id,
      scanCode: scanCode,
      roomName: roomName,
      wallLabel: wallLabel,
      timestampLabel: timestampLabel,
      createdAt: createdAt ?? this.createdAt,
      conditionScore: conditionScore,
      condition: condition,
      areaSqMeters: areaSqMeters,
      confidence: confidence,
      summaryText: summaryText,
      badgeText: badgeText,
      sampleVariant: sampleVariant,
      issues: issues ?? this.issues,
      imagePath: imagePath ?? this.imagePath,
      isSampleDemo: isSampleDemo,
      isSaved: isSaved ?? this.isSaved,
    );
  }

  @override
  List<Object?> get props => [
    id,
    scanCode,
    roomName,
    wallLabel,
    timestampLabel,
    createdAt,
    conditionScore,
    condition,
    areaSqMeters,
    confidence,
    summaryText,
    badgeText,
    sampleVariant,
    issues,
    imagePath,
    isSampleDemo,
    isSaved,
  ];
}
