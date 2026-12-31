// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings_collection.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetAppSettingsCollectionCollection on Isar {
  IsarCollection<AppSettingsCollection> get appSettingsCollections =>
      this.collection();
}

const AppSettingsCollectionSchema = CollectionSchema(
  name: r'AppSettingsCollection',
  id: -1201272823460988305,
  properties: {
    r'autoAlignGrid': PropertySchema(
      id: 0,
      name: r'autoAlignGrid',
      type: IsarType.bool,
    ),
    r'deviceId': PropertySchema(
      id: 1,
      name: r'deviceId',
      type: IsarType.string,
    ),
    r'deviceScanCount': PropertySchema(
      id: 2,
      name: r'deviceScanCount',
      type: IsarType.long,
    ),
    r'lastScanResetAt': PropertySchema(
      id: 3,
      name: r'lastScanResetAt',
      type: IsarType.dateTime,
    ),
    r'lidarAssist': PropertySchema(
      id: 4,
      name: r'lidarAssist',
      type: IsarType.bool,
    ),
    r'onboardingCompleted': PropertySchema(
      id: 5,
      name: r'onboardingCompleted',
      type: IsarType.bool,
    ),
    r'splashSeen': PropertySchema(
      id: 6,
      name: r'splashSeen',
      type: IsarType.bool,
    ),
    r'useMetricUnits': PropertySchema(
      id: 7,
      name: r'useMetricUnits',
      type: IsarType.bool,
    ),
  },

  estimateSize: _appSettingsCollectionEstimateSize,
  serialize: _appSettingsCollectionSerialize,
  deserialize: _appSettingsCollectionDeserialize,
  deserializeProp: _appSettingsCollectionDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _appSettingsCollectionGetId,
  getLinks: _appSettingsCollectionGetLinks,
  attach: _appSettingsCollectionAttach,
  version: '3.4.1',
);

int _appSettingsCollectionEstimateSize(
  AppSettingsCollection object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.deviceId.length * 3;
  return bytesCount;
}

void _appSettingsCollectionSerialize(
  AppSettingsCollection object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeBool(offsets[0], object.autoAlignGrid);
  writer.writeString(offsets[1], object.deviceId);
  writer.writeLong(offsets[2], object.deviceScanCount);
  writer.writeDateTime(offsets[3], object.lastScanResetAt);
  writer.writeBool(offsets[4], object.lidarAssist);
  writer.writeBool(offsets[5], object.onboardingCompleted);
  writer.writeBool(offsets[6], object.splashSeen);
  writer.writeBool(offsets[7], object.useMetricUnits);
}

AppSettingsCollection _appSettingsCollectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = AppSettingsCollection();
  object.autoAlignGrid = reader.readBool(offsets[0]);
  object.deviceId = reader.readString(offsets[1]);
  object.deviceScanCount = reader.readLong(offsets[2]);
  object.id = id;
  object.lastScanResetAt = reader.readDateTime(offsets[3]);
  object.lidarAssist = reader.readBool(offsets[4]);
  object.onboardingCompleted = reader.readBool(offsets[5]);
  object.splashSeen = reader.readBool(offsets[6]);
  object.useMetricUnits = reader.readBool(offsets[7]);
  return object;
}

P _appSettingsCollectionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readBool(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readDateTime(offset)) as P;
    case 4:
      return (reader.readBool(offset)) as P;
    case 5:
      return (reader.readBool(offset)) as P;
    case 6:
      return (reader.readBool(offset)) as P;
    case 7:
      return (reader.readBool(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _appSettingsCollectionGetId(AppSettingsCollection object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _appSettingsCollectionGetLinks(
  AppSettingsCollection object,
) {
  return [];
}

void _appSettingsCollectionAttach(
  IsarCollection<dynamic> col,
  Id id,
  AppSettingsCollection object,
) {
  object.id = id;
}

extension AppSettingsCollectionQueryWhereSort
    on QueryBuilder<AppSettingsCollection, AppSettingsCollection, QWhere> {
  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterWhere>
  anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension AppSettingsCollectionQueryWhere
    on
        QueryBuilder<
          AppSettingsCollection,
          AppSettingsCollection,
          QWhereClause
        > {
  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterWhereClause>
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterWhereClause>
  idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterWhereClause>
  idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension AppSettingsCollectionQueryFilter
    on
        QueryBuilder<
          AppSettingsCollection,
          AppSettingsCollection,
          QFilterCondition
        > {
  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  autoAlignGridEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'autoAlignGrid', value: value),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  deviceIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'deviceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  deviceIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'deviceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  deviceIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'deviceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  deviceIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'deviceId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  deviceIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'deviceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  deviceIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'deviceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  deviceIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'deviceId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  deviceIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'deviceId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  deviceIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'deviceId', value: ''),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  deviceIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'deviceId', value: ''),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  deviceScanCountEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'deviceScanCount', value: value),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  deviceScanCountGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'deviceScanCount',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  deviceScanCountLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'deviceScanCount',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  deviceScanCountBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'deviceScanCount',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  lastScanResetAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'lastScanResetAt', value: value),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  lastScanResetAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'lastScanResetAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  lastScanResetAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'lastScanResetAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  lastScanResetAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'lastScanResetAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  lidarAssistEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'lidarAssist', value: value),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  onboardingCompletedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'onboardingCompleted', value: value),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  splashSeenEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'splashSeen', value: value),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  useMetricUnitsEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'useMetricUnits', value: value),
      );
    });
  }
}

extension AppSettingsCollectionQueryObject
    on
        QueryBuilder<
          AppSettingsCollection,
          AppSettingsCollection,
          QFilterCondition
        > {}

extension AppSettingsCollectionQueryLinks
    on
        QueryBuilder<
          AppSettingsCollection,
          AppSettingsCollection,
          QFilterCondition
        > {}

extension AppSettingsCollectionQuerySortBy
    on QueryBuilder<AppSettingsCollection, AppSettingsCollection, QSortBy> {
  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByAutoAlignGrid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autoAlignGrid', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByAutoAlignGridDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autoAlignGrid', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByDeviceId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deviceId', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByDeviceIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deviceId', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByDeviceScanCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deviceScanCount', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByDeviceScanCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deviceScanCount', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByLastScanResetAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastScanResetAt', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByLastScanResetAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastScanResetAt', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByLidarAssist() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lidarAssist', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByLidarAssistDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lidarAssist', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByOnboardingCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'onboardingCompleted', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByOnboardingCompletedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'onboardingCompleted', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortBySplashSeen() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'splashSeen', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortBySplashSeenDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'splashSeen', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByUseMetricUnits() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'useMetricUnits', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByUseMetricUnitsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'useMetricUnits', Sort.desc);
    });
  }
}

extension AppSettingsCollectionQuerySortThenBy
    on QueryBuilder<AppSettingsCollection, AppSettingsCollection, QSortThenBy> {
  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByAutoAlignGrid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autoAlignGrid', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByAutoAlignGridDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autoAlignGrid', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByDeviceId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deviceId', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByDeviceIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deviceId', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByDeviceScanCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deviceScanCount', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByDeviceScanCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deviceScanCount', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByLastScanResetAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastScanResetAt', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByLastScanResetAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastScanResetAt', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByLidarAssist() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lidarAssist', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByLidarAssistDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lidarAssist', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByOnboardingCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'onboardingCompleted', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByOnboardingCompletedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'onboardingCompleted', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenBySplashSeen() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'splashSeen', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenBySplashSeenDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'splashSeen', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByUseMetricUnits() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'useMetricUnits', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByUseMetricUnitsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'useMetricUnits', Sort.desc);
    });
  }
}

extension AppSettingsCollectionQueryWhereDistinct
    on QueryBuilder<AppSettingsCollection, AppSettingsCollection, QDistinct> {
  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QDistinct>
  distinctByAutoAlignGrid() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'autoAlignGrid');
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QDistinct>
  distinctByDeviceId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'deviceId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QDistinct>
  distinctByDeviceScanCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'deviceScanCount');
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QDistinct>
  distinctByLastScanResetAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastScanResetAt');
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QDistinct>
  distinctByLidarAssist() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lidarAssist');
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QDistinct>
  distinctByOnboardingCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'onboardingCompleted');
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QDistinct>
  distinctBySplashSeen() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'splashSeen');
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QDistinct>
  distinctByUseMetricUnits() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'useMetricUnits');
    });
  }
}

extension AppSettingsCollectionQueryProperty
    on
        QueryBuilder<
          AppSettingsCollection,
          AppSettingsCollection,
          QQueryProperty
        > {
  QueryBuilder<AppSettingsCollection, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<AppSettingsCollection, bool, QQueryOperations>
  autoAlignGridProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'autoAlignGrid');
    });
  }

  QueryBuilder<AppSettingsCollection, String, QQueryOperations>
  deviceIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'deviceId');
    });
  }

  QueryBuilder<AppSettingsCollection, int, QQueryOperations>
  deviceScanCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'deviceScanCount');
    });
  }

  QueryBuilder<AppSettingsCollection, DateTime, QQueryOperations>
  lastScanResetAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastScanResetAt');
    });
  }

  QueryBuilder<AppSettingsCollection, bool, QQueryOperations>
  lidarAssistProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lidarAssist');
    });
  }

  QueryBuilder<AppSettingsCollection, bool, QQueryOperations>
  onboardingCompletedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'onboardingCompleted');
    });
  }

  QueryBuilder<AppSettingsCollection, bool, QQueryOperations>
  splashSeenProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'splashSeen');
    });
  }

  QueryBuilder<AppSettingsCollection, bool, QQueryOperations>
  useMetricUnitsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'useMetricUnits');
    });
  }
}
