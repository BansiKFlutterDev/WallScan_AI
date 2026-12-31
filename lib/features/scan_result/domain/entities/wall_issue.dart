import 'package:equatable/equatable.dart';

enum IssueSeverity { high, moderate, low }

enum IssueType { crack, peelingPaint, corrosion, dampness, mold }

class WallIssue extends Equatable {
  const WallIssue({
    required this.id,
    required this.markerNumber,
    required this.type,
    required this.title,
    required this.shortLabel,
    required this.severity,
    required this.summary,
    required this.dimensions,
    required this.confidence,
    required this.substrateLayer,
    required this.orientation,
    required this.actionWindow,
    required this.probableCause,
    required this.repairSteps,
    this.bboxLeft,
    this.bboxTop,
    this.bboxRight,
    this.bboxBottom,
    this.isResolved = false,
  });

  final String id;
  final int markerNumber;
  final IssueType type;
  final String title;
  final String shortLabel;
  final IssueSeverity severity;
  final String summary;
  final String dimensions;
  final double confidence;
  final String substrateLayer;
  final String orientation;
  final String actionWindow;
  final String probableCause;
  final List<String> repairSteps;

  /// Normalized bounding box coordinates in [0.0, 1.0] relative to original image.
  final double? bboxLeft;
  final double? bboxTop;
  final double? bboxRight;
  final double? bboxBottom;

  final bool isResolved;

  bool get hasBoundingBox =>
      bboxLeft != null &&
      bboxTop != null &&
      bboxRight != null &&
      bboxBottom != null;

  WallIssue copyWith({bool? isResolved}) {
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
      isResolved: isResolved ?? this.isResolved,
    );
  }

  @override
  List<Object?> get props => [
    id,
    markerNumber,
    type,
    title,
    shortLabel,
    severity,
    summary,
    dimensions,
    confidence,
    substrateLayer,
    orientation,
    actionWindow,
    probableCause,
    repairSteps,
    bboxLeft,
    bboxTop,
    bboxRight,
    bboxBottom,
    isResolved,
  ];
}
