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
    r'lidarAssist': PropertySchema(
      id: 1,
      name: r'lidarAssist',
      type: IsarType.bool,
    ),
    r'rewardCoins': PropertySchema(
      id: 2,
      name: r'rewardCoins',
      type: IsarType.long,
    ),
    r'rewardEnabled': PropertySchema(
      id: 3,
      name: r'rewardEnabled',
      type: IsarType.bool,
    ),
    r'useMetricUnits': PropertySchema(
      id: 4,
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
  return bytesCount;
}

void _appSettingsCollectionSerialize(
  AppSettingsCollection object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeBool(offsets[0], object.autoAlignGrid);
  writer.writeBool(offsets[1], object.lidarAssist);
  writer.writeLong(offsets[2], object.rewardCoins);
  writer.writeBool(offsets[3], object.rewardEnabled);
  writer.writeBool(offsets[4], object.useMetricUnits);
}

AppSettingsCollection _appSettingsCollectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = AppSettingsCollection();
  object.autoAlignGrid = reader.readBool(offsets[0]);
  object.id = id;
  object.lidarAssist = reader.readBool(offsets[1]);
  object.rewardCoins = reader.readLong(offsets[2]);
  object.rewardEnabled = reader.readBool(offsets[3]);
  object.useMetricUnits = reader.readBool(offsets[4]);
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
      return (reader.readBool(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readBool(offset)) as P;
    case 4:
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
  rewardCoinsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'rewardCoins', value: value),
      );
    });
  }

  QueryBuilder<
    AppSettingsCollection,
    AppSettingsCollection,
    QAfterFilterCondition
  >
  rewardCoinsGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'rewardCoins',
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
  rewardCoinsLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'rewardCoins',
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
  rewardCoinsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'rewardCoins',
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
  rewardEnabledEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'rewardEnabled', value: value),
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
  sortByRewardCoins() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardCoins', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByRewardCoinsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardCoins', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByRewardEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardEnabled', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  sortByRewardEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardEnabled', Sort.desc);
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
  thenByRewardCoins() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardCoins', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByRewardCoinsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardCoins', Sort.desc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByRewardEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardEnabled', Sort.asc);
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QAfterSortBy>
  thenByRewardEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rewardEnabled', Sort.desc);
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
  distinctByLidarAssist() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lidarAssist');
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QDistinct>
  distinctByRewardCoins() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rewardCoins');
    });
  }

  QueryBuilder<AppSettingsCollection, AppSettingsCollection, QDistinct>
  distinctByRewardEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rewardEnabled');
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

  QueryBuilder<AppSettingsCollection, bool, QQueryOperations>
  lidarAssistProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lidarAssist');
    });
  }

  QueryBuilder<AppSettingsCollection, int, QQueryOperations>
  rewardCoinsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rewardCoins');
    });
  }

  QueryBuilder<AppSettingsCollection, bool, QQueryOperations>
  rewardEnabledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rewardEnabled');
    });
  }

  QueryBuilder<AppSettingsCollection, bool, QQueryOperations>
  useMetricUnitsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'useMetricUnits');
    });
  }
}
