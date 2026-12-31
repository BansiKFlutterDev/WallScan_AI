// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wall_scan_collection.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetWallScanCollectionCollection on Isar {
  IsarCollection<WallScanCollection> get wallScanCollections =>
      this.collection();
}

const WallScanCollectionSchema = CollectionSchema(
  name: r'WallScanCollection',
  id: 7379326718775781560,
  properties: {
    r'areaSqMeters': PropertySchema(
      id: 0,
      name: r'areaSqMeters',
      type: IsarType.double,
    ),
    r'badgeText': PropertySchema(
      id: 1,
      name: r'badgeText',
      type: IsarType.string,
    ),
    r'condition': PropertySchema(
      id: 2,
      name: r'condition',
      type: IsarType.string,
      enumMap: _WallScanCollectionconditionEnumValueMap,
    ),
    r'conditionScore': PropertySchema(
      id: 3,
      name: r'conditionScore',
      type: IsarType.long,
    ),
    r'confidence': PropertySchema(
      id: 4,
      name: r'confidence',
      type: IsarType.double,
    ),
    r'createdAt': PropertySchema(
      id: 5,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'imagePath': PropertySchema(
      id: 6,
      name: r'imagePath',
      type: IsarType.string,
    ),
    r'isSampleDemo': PropertySchema(
      id: 7,
      name: r'isSampleDemo',
      type: IsarType.bool,
    ),
    r'issues': PropertySchema(
      id: 8,
      name: r'issues',
      type: IsarType.objectList,

      target: r'WallIssueEmbedded',
    ),
    r'roomName': PropertySchema(
      id: 9,
      name: r'roomName',
      type: IsarType.string,
    ),
    r'sampleVariant': PropertySchema(
      id: 10,
      name: r'sampleVariant',
      type: IsarType.long,
    ),
    r'scanCode': PropertySchema(
      id: 11,
      name: r'scanCode',
      type: IsarType.string,
    ),
    r'scanId': PropertySchema(id: 12, name: r'scanId', type: IsarType.string),
    r'summaryText': PropertySchema(
      id: 13,
      name: r'summaryText',
      type: IsarType.string,
    ),
    r'timestampLabel': PropertySchema(
      id: 14,
      name: r'timestampLabel',
      type: IsarType.string,
    ),
    r'wallLabel': PropertySchema(
      id: 15,
      name: r'wallLabel',
      type: IsarType.string,
    ),
  },

  estimateSize: _wallScanCollectionEstimateSize,
  serialize: _wallScanCollectionSerialize,
  deserialize: _wallScanCollectionDeserialize,
  deserializeProp: _wallScanCollectionDeserializeProp,
  idName: r'isarId',
  indexes: {
    r'scanId': IndexSchema(
      id: -3673513951038601475,
      name: r'scanId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'scanId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'createdAt': IndexSchema(
      id: -3433535483987302584,
      name: r'createdAt',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'createdAt',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {r'WallIssueEmbedded': WallIssueEmbeddedSchema},

  getId: _wallScanCollectionGetId,
  getLinks: _wallScanCollectionGetLinks,
  attach: _wallScanCollectionAttach,
  version: '3.4.1',
);

int _wallScanCollectionEstimateSize(
  WallScanCollection object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.badgeText.length * 3;
  bytesCount += 3 + object.condition.name.length * 3;
  {
    final value = object.imagePath;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.issues.length * 3;
  {
    final offsets = allOffsets[WallIssueEmbedded]!;
    for (var i = 0; i < object.issues.length; i++) {
      final value = object.issues[i];
      bytesCount += WallIssueEmbeddedSchema.estimateSize(
        value,
        offsets,
        allOffsets,
      );
    }
  }
  bytesCount += 3 + object.roomName.length * 3;
  bytesCount += 3 + object.scanCode.length * 3;
  bytesCount += 3 + object.scanId.length * 3;
  bytesCount += 3 + object.summaryText.length * 3;
  bytesCount += 3 + object.timestampLabel.length * 3;
  bytesCount += 3 + object.wallLabel.length * 3;
  return bytesCount;
}

void _wallScanCollectionSerialize(
  WallScanCollection object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.areaSqMeters);
  writer.writeString(offsets[1], object.badgeText);
  writer.writeString(offsets[2], object.condition.name);
  writer.writeLong(offsets[3], object.conditionScore);
  writer.writeDouble(offsets[4], object.confidence);
  writer.writeDateTime(offsets[5], object.createdAt);
  writer.writeString(offsets[6], object.imagePath);
  writer.writeBool(offsets[7], object.isSampleDemo);
  writer.writeObjectList<WallIssueEmbedded>(
    offsets[8],
    allOffsets,
    WallIssueEmbeddedSchema.serialize,
    object.issues,
  );
  writer.writeString(offsets[9], object.roomName);
  writer.writeLong(offsets[10], object.sampleVariant);
  writer.writeString(offsets[11], object.scanCode);
  writer.writeString(offsets[12], object.scanId);
  writer.writeString(offsets[13], object.summaryText);
  writer.writeString(offsets[14], object.timestampLabel);
  writer.writeString(offsets[15], object.wallLabel);
}

WallScanCollection _wallScanCollectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = WallScanCollection();
  object.areaSqMeters = reader.readDouble(offsets[0]);
  object.badgeText = reader.readString(offsets[1]);
  object.condition =
      _WallScanCollectionconditionValueEnumMap[reader.readStringOrNull(
        offsets[2],
      )] ??
      ScanCondition.attentionNeeded;
  object.conditionScore = reader.readLong(offsets[3]);
  object.confidence = reader.readDouble(offsets[4]);
  object.createdAt = reader.readDateTime(offsets[5]);
  object.imagePath = reader.readStringOrNull(offsets[6]);
  object.isSampleDemo = reader.readBool(offsets[7]);
  object.isarId = id;
  object.issues =
      reader.readObjectList<WallIssueEmbedded>(
        offsets[8],
        WallIssueEmbeddedSchema.deserialize,
        allOffsets,
        WallIssueEmbedded(),
      ) ??
      [];
  object.roomName = reader.readString(offsets[9]);
  object.sampleVariant = reader.readLong(offsets[10]);
  object.scanCode = reader.readString(offsets[11]);
  object.scanId = reader.readString(offsets[12]);
  object.summaryText = reader.readString(offsets[13]);
  object.timestampLabel = reader.readString(offsets[14]);
  object.wallLabel = reader.readString(offsets[15]);
  return object;
}

P _wallScanCollectionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (_WallScanCollectionconditionValueEnumMap[reader.readStringOrNull(
                offset,
              )] ??
              ScanCondition.attentionNeeded)
          as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readDouble(offset)) as P;
    case 5:
      return (reader.readDateTime(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (reader.readBool(offset)) as P;
    case 8:
      return (reader.readObjectList<WallIssueEmbedded>(
                offset,
                WallIssueEmbeddedSchema.deserialize,
                allOffsets,
                WallIssueEmbedded(),
              ) ??
              [])
          as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readLong(offset)) as P;
    case 11:
      return (reader.readString(offset)) as P;
    case 12:
      return (reader.readString(offset)) as P;
    case 13:
      return (reader.readString(offset)) as P;
    case 14:
      return (reader.readString(offset)) as P;
    case 15:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _WallScanCollectionconditionEnumValueMap = {
  r'attentionNeeded': r'attentionNeeded',
  r'monitor': r'monitor',
  r'clear': r'clear',
};
const _WallScanCollectionconditionValueEnumMap = {
  r'attentionNeeded': ScanCondition.attentionNeeded,
  r'monitor': ScanCondition.monitor,
  r'clear': ScanCondition.clear,
};

Id _wallScanCollectionGetId(WallScanCollection object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _wallScanCollectionGetLinks(
  WallScanCollection object,
) {
  return [];
}

void _wallScanCollectionAttach(
  IsarCollection<dynamic> col,
  Id id,
  WallScanCollection object,
) {
  object.isarId = id;
}

extension WallScanCollectionByIndex on IsarCollection<WallScanCollection> {
  Future<WallScanCollection?> getByScanId(String scanId) {
    return getByIndex(r'scanId', [scanId]);
  }

  WallScanCollection? getByScanIdSync(String scanId) {
    return getByIndexSync(r'scanId', [scanId]);
  }

  Future<bool> deleteByScanId(String scanId) {
    return deleteByIndex(r'scanId', [scanId]);
  }

  bool deleteByScanIdSync(String scanId) {
    return deleteByIndexSync(r'scanId', [scanId]);
  }

  Future<List<WallScanCollection?>> getAllByScanId(List<String> scanIdValues) {
    final values = scanIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'scanId', values);
  }

  List<WallScanCollection?> getAllByScanIdSync(List<String> scanIdValues) {
    final values = scanIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'scanId', values);
  }

  Future<int> deleteAllByScanId(List<String> scanIdValues) {
    final values = scanIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'scanId', values);
  }

  int deleteAllByScanIdSync(List<String> scanIdValues) {
    final values = scanIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'scanId', values);
  }

  Future<Id> putByScanId(WallScanCollection object) {
    return putByIndex(r'scanId', object);
  }

  Id putByScanIdSync(WallScanCollection object, {bool saveLinks = true}) {
    return putByIndexSync(r'scanId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByScanId(List<WallScanCollection> objects) {
    return putAllByIndex(r'scanId', objects);
  }

  List<Id> putAllByScanIdSync(
    List<WallScanCollection> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'scanId', objects, saveLinks: saveLinks);
  }
}

extension WallScanCollectionQueryWhereSort
    on QueryBuilder<WallScanCollection, WallScanCollection, QWhere> {
  QueryBuilder<WallScanCollection, WallScanCollection, QAfterWhere>
  anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterWhere>
  anyCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'createdAt'),
      );
    });
  }
}

extension WallScanCollectionQueryWhere
    on QueryBuilder<WallScanCollection, WallScanCollection, QWhereClause> {
  QueryBuilder<WallScanCollection, WallScanCollection, QAfterWhereClause>
  isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(lower: isarId, upper: isarId),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterWhereClause>
  isarIdNotEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterWhereClause>
  isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterWhereClause>
  isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterWhereClause>
  isarIdBetween(
    Id lowerIsarId,
    Id upperIsarId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerIsarId,
          includeLower: includeLower,
          upper: upperIsarId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterWhereClause>
  scanIdEqualTo(String scanId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'scanId', value: [scanId]),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterWhereClause>
  scanIdNotEqualTo(String scanId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'scanId',
                lower: [],
                upper: [scanId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'scanId',
                lower: [scanId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'scanId',
                lower: [scanId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'scanId',
                lower: [],
                upper: [scanId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterWhereClause>
  createdAtEqualTo(DateTime createdAt) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'createdAt', value: [createdAt]),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterWhereClause>
  createdAtNotEqualTo(DateTime createdAt) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'createdAt',
                lower: [],
                upper: [createdAt],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'createdAt',
                lower: [createdAt],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'createdAt',
                lower: [createdAt],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'createdAt',
                lower: [],
                upper: [createdAt],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterWhereClause>
  createdAtGreaterThan(DateTime createdAt, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'createdAt',
          lower: [createdAt],
          includeLower: include,
          upper: [],
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterWhereClause>
  createdAtLessThan(DateTime createdAt, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'createdAt',
          lower: [],
          upper: [createdAt],
          includeUpper: include,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterWhereClause>
  createdAtBetween(
    DateTime lowerCreatedAt,
    DateTime upperCreatedAt, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.between(
          indexName: r'createdAt',
          lower: [lowerCreatedAt],
          includeLower: includeLower,
          upper: [upperCreatedAt],
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension WallScanCollectionQueryFilter
    on QueryBuilder<WallScanCollection, WallScanCollection, QFilterCondition> {
  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  areaSqMetersEqualTo(double value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'areaSqMeters',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  areaSqMetersGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'areaSqMeters',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  areaSqMetersLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'areaSqMeters',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  areaSqMetersBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'areaSqMeters',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  badgeTextEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'badgeText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  badgeTextGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'badgeText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  badgeTextLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'badgeText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  badgeTextBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'badgeText',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  badgeTextStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'badgeText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  badgeTextEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'badgeText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  badgeTextContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'badgeText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  badgeTextMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'badgeText',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  badgeTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'badgeText', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  badgeTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'badgeText', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  conditionEqualTo(ScanCondition value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'condition',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  conditionGreaterThan(
    ScanCondition value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'condition',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  conditionLessThan(
    ScanCondition value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'condition',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  conditionBetween(
    ScanCondition lower,
    ScanCondition upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'condition',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  conditionStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'condition',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  conditionEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'condition',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  conditionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'condition',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  conditionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'condition',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  conditionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'condition', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  conditionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'condition', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  conditionScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'conditionScore', value: value),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  conditionScoreGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'conditionScore',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  conditionScoreLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'conditionScore',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  conditionScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'conditionScore',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  confidenceEqualTo(double value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'confidence',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  confidenceGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'confidence',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  confidenceLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'confidence',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  confidenceBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'confidence',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  createdAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  createdAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'createdAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  imagePathIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'imagePath'),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  imagePathIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'imagePath'),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  imagePathEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'imagePath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  imagePathGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'imagePath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  imagePathLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'imagePath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  imagePathBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'imagePath',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  imagePathStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'imagePath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  imagePathEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'imagePath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  imagePathContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'imagePath',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  imagePathMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'imagePath',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  imagePathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'imagePath', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  imagePathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'imagePath', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  isSampleDemoEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isSampleDemo', value: value),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isarId', value: value),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  isarIdGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'isarId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  isarIdLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'isarId',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  isarIdBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'isarId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  issuesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'issues', length, true, length, true);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  issuesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'issues', 0, true, 0, true);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  issuesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'issues', 0, false, 999999, true);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  issuesLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'issues', 0, true, length, include);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  issuesLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'issues', length, include, 999999, true);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  issuesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'issues',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  roomNameEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'roomName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  roomNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'roomName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  roomNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'roomName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  roomNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'roomName',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  roomNameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'roomName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  roomNameEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'roomName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  roomNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'roomName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  roomNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'roomName',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  roomNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'roomName', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  roomNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'roomName', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  sampleVariantEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'sampleVariant', value: value),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  sampleVariantGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'sampleVariant',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  sampleVariantLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'sampleVariant',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  sampleVariantBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'sampleVariant',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanCodeEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'scanCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanCodeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'scanCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanCodeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'scanCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanCodeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'scanCode',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanCodeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'scanCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanCodeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'scanCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanCodeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'scanCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanCodeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'scanCode',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanCodeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'scanCode', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanCodeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'scanCode', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'scanId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'scanId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'scanId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'scanId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'scanId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'scanId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'scanId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'scanId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'scanId', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  scanIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'scanId', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  summaryTextEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'summaryText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  summaryTextGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'summaryText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  summaryTextLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'summaryText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  summaryTextBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'summaryText',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  summaryTextStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'summaryText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  summaryTextEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'summaryText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  summaryTextContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'summaryText',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  summaryTextMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'summaryText',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  summaryTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'summaryText', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  summaryTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'summaryText', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  timestampLabelEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'timestampLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  timestampLabelGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'timestampLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  timestampLabelLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'timestampLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  timestampLabelBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'timestampLabel',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  timestampLabelStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'timestampLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  timestampLabelEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'timestampLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  timestampLabelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'timestampLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  timestampLabelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'timestampLabel',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  timestampLabelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'timestampLabel', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  timestampLabelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'timestampLabel', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  wallLabelEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'wallLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  wallLabelGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'wallLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  wallLabelLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'wallLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  wallLabelBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'wallLabel',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  wallLabelStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'wallLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  wallLabelEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'wallLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  wallLabelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'wallLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  wallLabelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'wallLabel',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  wallLabelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'wallLabel', value: ''),
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  wallLabelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'wallLabel', value: ''),
      );
    });
  }
}

extension WallScanCollectionQueryObject
    on QueryBuilder<WallScanCollection, WallScanCollection, QFilterCondition> {
  QueryBuilder<WallScanCollection, WallScanCollection, QAfterFilterCondition>
  issuesElement(FilterQuery<WallIssueEmbedded> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'issues');
    });
  }
}

extension WallScanCollectionQueryLinks
    on QueryBuilder<WallScanCollection, WallScanCollection, QFilterCondition> {}

extension WallScanCollectionQuerySortBy
    on QueryBuilder<WallScanCollection, WallScanCollection, QSortBy> {
  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByAreaSqMeters() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'areaSqMeters', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByAreaSqMetersDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'areaSqMeters', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByBadgeText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'badgeText', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByBadgeTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'badgeText', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByCondition() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'condition', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByConditionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'condition', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByConditionScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'conditionScore', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByConditionScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'conditionScore', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByConfidence() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'confidence', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByConfidenceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'confidence', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByImagePath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'imagePath', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByImagePathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'imagePath', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByIsSampleDemo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSampleDemo', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByIsSampleDemoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSampleDemo', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByRoomName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'roomName', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByRoomNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'roomName', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortBySampleVariant() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sampleVariant', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortBySampleVariantDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sampleVariant', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByScanCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scanCode', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByScanCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scanCode', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByScanId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scanId', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByScanIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scanId', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortBySummaryText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'summaryText', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortBySummaryTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'summaryText', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByTimestampLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestampLabel', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByTimestampLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestampLabel', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByWallLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'wallLabel', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  sortByWallLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'wallLabel', Sort.desc);
    });
  }
}

extension WallScanCollectionQuerySortThenBy
    on QueryBuilder<WallScanCollection, WallScanCollection, QSortThenBy> {
  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByAreaSqMeters() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'areaSqMeters', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByAreaSqMetersDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'areaSqMeters', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByBadgeText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'badgeText', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByBadgeTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'badgeText', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByCondition() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'condition', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByConditionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'condition', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByConditionScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'conditionScore', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByConditionScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'conditionScore', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByConfidence() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'confidence', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByConfidenceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'confidence', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByImagePath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'imagePath', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByImagePathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'imagePath', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByIsSampleDemo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSampleDemo', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByIsSampleDemoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSampleDemo', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByRoomName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'roomName', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByRoomNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'roomName', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenBySampleVariant() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sampleVariant', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenBySampleVariantDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sampleVariant', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByScanCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scanCode', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByScanCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scanCode', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByScanId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scanId', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByScanIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scanId', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenBySummaryText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'summaryText', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenBySummaryTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'summaryText', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByTimestampLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestampLabel', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByTimestampLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestampLabel', Sort.desc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByWallLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'wallLabel', Sort.asc);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QAfterSortBy>
  thenByWallLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'wallLabel', Sort.desc);
    });
  }
}

extension WallScanCollectionQueryWhereDistinct
    on QueryBuilder<WallScanCollection, WallScanCollection, QDistinct> {
  QueryBuilder<WallScanCollection, WallScanCollection, QDistinct>
  distinctByAreaSqMeters() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'areaSqMeters');
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QDistinct>
  distinctByBadgeText({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'badgeText', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QDistinct>
  distinctByCondition({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'condition', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QDistinct>
  distinctByConditionScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'conditionScore');
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QDistinct>
  distinctByConfidence() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'confidence');
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QDistinct>
  distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QDistinct>
  distinctByImagePath({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'imagePath', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QDistinct>
  distinctByIsSampleDemo() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isSampleDemo');
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QDistinct>
  distinctByRoomName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'roomName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QDistinct>
  distinctBySampleVariant() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sampleVariant');
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QDistinct>
  distinctByScanCode({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'scanCode', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QDistinct>
  distinctByScanId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'scanId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QDistinct>
  distinctBySummaryText({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'summaryText', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QDistinct>
  distinctByTimestampLabel({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'timestampLabel',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<WallScanCollection, WallScanCollection, QDistinct>
  distinctByWallLabel({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'wallLabel', caseSensitive: caseSensitive);
    });
  }
}

extension WallScanCollectionQueryProperty
    on QueryBuilder<WallScanCollection, WallScanCollection, QQueryProperty> {
  QueryBuilder<WallScanCollection, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<WallScanCollection, double, QQueryOperations>
  areaSqMetersProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'areaSqMeters');
    });
  }

  QueryBuilder<WallScanCollection, String, QQueryOperations>
  badgeTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'badgeText');
    });
  }

  QueryBuilder<WallScanCollection, ScanCondition, QQueryOperations>
  conditionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'condition');
    });
  }

  QueryBuilder<WallScanCollection, int, QQueryOperations>
  conditionScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'conditionScore');
    });
  }

  QueryBuilder<WallScanCollection, double, QQueryOperations>
  confidenceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'confidence');
    });
  }

  QueryBuilder<WallScanCollection, DateTime, QQueryOperations>
  createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<WallScanCollection, String?, QQueryOperations>
  imagePathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'imagePath');
    });
  }

  QueryBuilder<WallScanCollection, bool, QQueryOperations>
  isSampleDemoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isSampleDemo');
    });
  }

  QueryBuilder<WallScanCollection, List<WallIssueEmbedded>, QQueryOperations>
  issuesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'issues');
    });
  }

  QueryBuilder<WallScanCollection, String, QQueryOperations>
  roomNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'roomName');
    });
  }

  QueryBuilder<WallScanCollection, int, QQueryOperations>
  sampleVariantProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sampleVariant');
    });
  }

  QueryBuilder<WallScanCollection, String, QQueryOperations>
  scanCodeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'scanCode');
    });
  }

  QueryBuilder<WallScanCollection, String, QQueryOperations> scanIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'scanId');
    });
  }

  QueryBuilder<WallScanCollection, String, QQueryOperations>
  summaryTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'summaryText');
    });
  }

  QueryBuilder<WallScanCollection, String, QQueryOperations>
  timestampLabelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'timestampLabel');
    });
  }

  QueryBuilder<WallScanCollection, String, QQueryOperations>
  wallLabelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'wallLabel');
    });
  }
}

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

const WallIssueEmbeddedSchema = Schema(
  name: r'WallIssueEmbedded',
  id: 7460567602289437799,
  properties: {
    r'actionWindow': PropertySchema(
      id: 0,
      name: r'actionWindow',
      type: IsarType.string,
    ),
    r'bboxBottom': PropertySchema(
      id: 1,
      name: r'bboxBottom',
      type: IsarType.double,
    ),
    r'bboxLeft': PropertySchema(
      id: 2,
      name: r'bboxLeft',
      type: IsarType.double,
    ),
    r'bboxRight': PropertySchema(
      id: 3,
      name: r'bboxRight',
      type: IsarType.double,
    ),
    r'bboxTop': PropertySchema(id: 4, name: r'bboxTop', type: IsarType.double),
    r'confidence': PropertySchema(
      id: 5,
      name: r'confidence',
      type: IsarType.double,
    ),
    r'dimensions': PropertySchema(
      id: 6,
      name: r'dimensions',
      type: IsarType.string,
    ),
    r'id': PropertySchema(id: 7, name: r'id', type: IsarType.string),
    r'isResolved': PropertySchema(
      id: 8,
      name: r'isResolved',
      type: IsarType.bool,
    ),
    r'markerNumber': PropertySchema(
      id: 9,
      name: r'markerNumber',
      type: IsarType.long,
    ),
    r'orientation': PropertySchema(
      id: 10,
      name: r'orientation',
      type: IsarType.string,
    ),
    r'probableCause': PropertySchema(
      id: 11,
      name: r'probableCause',
      type: IsarType.string,
    ),
    r'repairSteps': PropertySchema(
      id: 12,
      name: r'repairSteps',
      type: IsarType.stringList,
    ),
    r'severity': PropertySchema(
      id: 13,
      name: r'severity',
      type: IsarType.string,
      enumMap: _WallIssueEmbeddedseverityEnumValueMap,
    ),
    r'shortLabel': PropertySchema(
      id: 14,
      name: r'shortLabel',
      type: IsarType.string,
    ),
    r'substrateLayer': PropertySchema(
      id: 15,
      name: r'substrateLayer',
      type: IsarType.string,
    ),
    r'summary': PropertySchema(id: 16, name: r'summary', type: IsarType.string),
    r'title': PropertySchema(id: 17, name: r'title', type: IsarType.string),
    r'type': PropertySchema(
      id: 18,
      name: r'type',
      type: IsarType.string,
      enumMap: _WallIssueEmbeddedtypeEnumValueMap,
    ),
  },

  estimateSize: _wallIssueEmbeddedEstimateSize,
  serialize: _wallIssueEmbeddedSerialize,
  deserialize: _wallIssueEmbeddedDeserialize,
  deserializeProp: _wallIssueEmbeddedDeserializeProp,
);

int _wallIssueEmbeddedEstimateSize(
  WallIssueEmbedded object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.actionWindow.length * 3;
  bytesCount += 3 + object.dimensions.length * 3;
  bytesCount += 3 + object.id.length * 3;
  bytesCount += 3 + object.orientation.length * 3;
  bytesCount += 3 + object.probableCause.length * 3;
  bytesCount += 3 + object.repairSteps.length * 3;
  {
    for (var i = 0; i < object.repairSteps.length; i++) {
      final value = object.repairSteps[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.severity.name.length * 3;
  bytesCount += 3 + object.shortLabel.length * 3;
  bytesCount += 3 + object.substrateLayer.length * 3;
  bytesCount += 3 + object.summary.length * 3;
  bytesCount += 3 + object.title.length * 3;
  bytesCount += 3 + object.type.name.length * 3;
  return bytesCount;
}

void _wallIssueEmbeddedSerialize(
  WallIssueEmbedded object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.actionWindow);
  writer.writeDouble(offsets[1], object.bboxBottom);
  writer.writeDouble(offsets[2], object.bboxLeft);
  writer.writeDouble(offsets[3], object.bboxRight);
  writer.writeDouble(offsets[4], object.bboxTop);
  writer.writeDouble(offsets[5], object.confidence);
  writer.writeString(offsets[6], object.dimensions);
  writer.writeString(offsets[7], object.id);
  writer.writeBool(offsets[8], object.isResolved);
  writer.writeLong(offsets[9], object.markerNumber);
  writer.writeString(offsets[10], object.orientation);
  writer.writeString(offsets[11], object.probableCause);
  writer.writeStringList(offsets[12], object.repairSteps);
  writer.writeString(offsets[13], object.severity.name);
  writer.writeString(offsets[14], object.shortLabel);
  writer.writeString(offsets[15], object.substrateLayer);
  writer.writeString(offsets[16], object.summary);
  writer.writeString(offsets[17], object.title);
  writer.writeString(offsets[18], object.type.name);
}

WallIssueEmbedded _wallIssueEmbeddedDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = WallIssueEmbedded();
  object.actionWindow = reader.readString(offsets[0]);
  object.bboxBottom = reader.readDoubleOrNull(offsets[1]);
  object.bboxLeft = reader.readDoubleOrNull(offsets[2]);
  object.bboxRight = reader.readDoubleOrNull(offsets[3]);
  object.bboxTop = reader.readDoubleOrNull(offsets[4]);
  object.confidence = reader.readDouble(offsets[5]);
  object.dimensions = reader.readString(offsets[6]);
  object.id = reader.readString(offsets[7]);
  object.isResolved = reader.readBool(offsets[8]);
  object.markerNumber = reader.readLong(offsets[9]);
  object.orientation = reader.readString(offsets[10]);
  object.probableCause = reader.readString(offsets[11]);
  object.repairSteps = reader.readStringList(offsets[12]) ?? [];
  object.severity =
      _WallIssueEmbeddedseverityValueEnumMap[reader.readStringOrNull(
        offsets[13],
      )] ??
      IssueSeverity.high;
  object.shortLabel = reader.readString(offsets[14]);
  object.substrateLayer = reader.readString(offsets[15]);
  object.summary = reader.readString(offsets[16]);
  object.title = reader.readString(offsets[17]);
  object.type =
      _WallIssueEmbeddedtypeValueEnumMap[reader.readStringOrNull(
        offsets[18],
      )] ??
      IssueType.crack;
  return object;
}

P _wallIssueEmbeddedDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDoubleOrNull(offset)) as P;
    case 2:
      return (reader.readDoubleOrNull(offset)) as P;
    case 3:
      return (reader.readDoubleOrNull(offset)) as P;
    case 4:
      return (reader.readDoubleOrNull(offset)) as P;
    case 5:
      return (reader.readDouble(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readBool(offset)) as P;
    case 9:
      return (reader.readLong(offset)) as P;
    case 10:
      return (reader.readString(offset)) as P;
    case 11:
      return (reader.readString(offset)) as P;
    case 12:
      return (reader.readStringList(offset) ?? []) as P;
    case 13:
      return (_WallIssueEmbeddedseverityValueEnumMap[reader.readStringOrNull(
                offset,
              )] ??
              IssueSeverity.high)
          as P;
    case 14:
      return (reader.readString(offset)) as P;
    case 15:
      return (reader.readString(offset)) as P;
    case 16:
      return (reader.readString(offset)) as P;
    case 17:
      return (reader.readString(offset)) as P;
    case 18:
      return (_WallIssueEmbeddedtypeValueEnumMap[reader.readStringOrNull(
                offset,
              )] ??
              IssueType.crack)
          as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _WallIssueEmbeddedseverityEnumValueMap = {
  r'high': r'high',
  r'moderate': r'moderate',
  r'low': r'low',
};
const _WallIssueEmbeddedseverityValueEnumMap = {
  r'high': IssueSeverity.high,
  r'moderate': IssueSeverity.moderate,
  r'low': IssueSeverity.low,
};
const _WallIssueEmbeddedtypeEnumValueMap = {
  r'crack': r'crack',
  r'peelingPaint': r'peelingPaint',
  r'corrosion': r'corrosion',
  r'dampness': r'dampness',
  r'mold': r'mold',
};
const _WallIssueEmbeddedtypeValueEnumMap = {
  r'crack': IssueType.crack,
  r'peelingPaint': IssueType.peelingPaint,
  r'corrosion': IssueType.corrosion,
  r'dampness': IssueType.dampness,
  r'mold': IssueType.mold,
};

extension WallIssueEmbeddedQueryFilter
    on QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QFilterCondition> {
  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  actionWindowEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'actionWindow',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  actionWindowGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'actionWindow',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  actionWindowLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'actionWindow',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  actionWindowBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'actionWindow',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  actionWindowStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'actionWindow',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  actionWindowEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'actionWindow',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  actionWindowContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'actionWindow',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  actionWindowMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'actionWindow',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  actionWindowIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'actionWindow', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  actionWindowIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'actionWindow', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxBottomIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'bboxBottom'),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxBottomIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'bboxBottom'),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxBottomEqualTo(double? value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'bboxBottom',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxBottomGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'bboxBottom',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxBottomLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'bboxBottom',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxBottomBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'bboxBottom',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxLeftIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'bboxLeft'),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxLeftIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'bboxLeft'),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxLeftEqualTo(double? value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'bboxLeft',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxLeftGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'bboxLeft',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxLeftLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'bboxLeft',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxLeftBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'bboxLeft',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxRightIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'bboxRight'),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxRightIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'bboxRight'),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxRightEqualTo(double? value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'bboxRight',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxRightGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'bboxRight',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxRightLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'bboxRight',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxRightBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'bboxRight',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxTopIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'bboxTop'),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxTopIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'bboxTop'),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxTopEqualTo(double? value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'bboxTop',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxTopGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'bboxTop',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxTopLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'bboxTop',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  bboxTopBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'bboxTop',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  confidenceEqualTo(double value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'confidence',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  confidenceGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'confidence',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  confidenceLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'confidence',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  confidenceBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'confidence',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  dimensionsEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'dimensions',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  dimensionsGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'dimensions',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  dimensionsLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'dimensions',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  dimensionsBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'dimensions',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  dimensionsStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'dimensions',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  dimensionsEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'dimensions',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  dimensionsContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'dimensions',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  dimensionsMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'dimensions',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  dimensionsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'dimensions', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  dimensionsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'dimensions', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  idEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  idGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  idLessThan(String value, {bool include = false, bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  idBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  idStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  idEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  idContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'id',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  idMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'id',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'id', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  isResolvedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isResolved', value: value),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  markerNumberEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'markerNumber', value: value),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  markerNumberGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'markerNumber',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  markerNumberLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'markerNumber',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  markerNumberBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'markerNumber',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  orientationEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'orientation',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  orientationGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'orientation',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  orientationLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'orientation',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  orientationBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'orientation',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  orientationStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'orientation',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  orientationEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'orientation',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  orientationContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'orientation',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  orientationMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'orientation',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  orientationIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'orientation', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  orientationIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'orientation', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  probableCauseEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'probableCause',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  probableCauseGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'probableCause',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  probableCauseLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'probableCause',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  probableCauseBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'probableCause',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  probableCauseStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'probableCause',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  probableCauseEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'probableCause',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  probableCauseContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'probableCause',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  probableCauseMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'probableCause',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  probableCauseIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'probableCause', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  probableCauseIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'probableCause', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  repairStepsElementEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'repairSteps',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  repairStepsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'repairSteps',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  repairStepsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'repairSteps',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  repairStepsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'repairSteps',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  repairStepsElementStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'repairSteps',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  repairStepsElementEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'repairSteps',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  repairStepsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'repairSteps',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  repairStepsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'repairSteps',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  repairStepsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'repairSteps', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  repairStepsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'repairSteps', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  repairStepsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'repairSteps', length, true, length, true);
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  repairStepsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'repairSteps', 0, true, 0, true);
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  repairStepsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'repairSteps', 0, false, 999999, true);
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  repairStepsLengthLessThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'repairSteps', 0, true, length, include);
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  repairStepsLengthGreaterThan(int length, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(r'repairSteps', length, include, 999999, true);
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  repairStepsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'repairSteps',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  severityEqualTo(IssueSeverity value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'severity',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  severityGreaterThan(
    IssueSeverity value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'severity',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  severityLessThan(
    IssueSeverity value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'severity',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  severityBetween(
    IssueSeverity lower,
    IssueSeverity upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'severity',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  severityStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'severity',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  severityEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'severity',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  severityContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'severity',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  severityMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'severity',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  severityIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'severity', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  severityIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'severity', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  shortLabelEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'shortLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  shortLabelGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'shortLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  shortLabelLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'shortLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  shortLabelBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'shortLabel',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  shortLabelStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'shortLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  shortLabelEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'shortLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  shortLabelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'shortLabel',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  shortLabelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'shortLabel',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  shortLabelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'shortLabel', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  shortLabelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'shortLabel', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  substrateLayerEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'substrateLayer',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  substrateLayerGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'substrateLayer',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  substrateLayerLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'substrateLayer',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  substrateLayerBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'substrateLayer',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  substrateLayerStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'substrateLayer',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  substrateLayerEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'substrateLayer',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  substrateLayerContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'substrateLayer',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  substrateLayerMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'substrateLayer',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  substrateLayerIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'substrateLayer', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  substrateLayerIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'substrateLayer', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  summaryEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'summary',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  summaryGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'summary',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  summaryLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'summary',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  summaryBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'summary',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  summaryStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'summary',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  summaryEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'summary',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  summaryContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'summary',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  summaryMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'summary',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  summaryIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'summary', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  summaryIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'summary', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  titleEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  titleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  titleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  titleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'title',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  titleStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  titleEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  titleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'title',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  titleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'title',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'title', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'title', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  typeEqualTo(IssueType value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'type',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  typeGreaterThan(
    IssueType value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'type',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  typeLessThan(
    IssueType value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'type',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  typeBetween(
    IssueType lower,
    IssueType upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'type',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  typeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'type',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  typeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'type',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  typeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'type',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  typeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'type',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  typeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'type', value: ''),
      );
    });
  }

  QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QAfterFilterCondition>
  typeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'type', value: ''),
      );
    });
  }
}

extension WallIssueEmbeddedQueryObject
    on QueryBuilder<WallIssueEmbedded, WallIssueEmbedded, QFilterCondition> {}
