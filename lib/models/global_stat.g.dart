// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'global_stat.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetGlobalStatCollection on Isar {
  IsarCollection<GlobalStat> get globalStats => this.collection();
}

const GlobalStatSchema = CollectionSchema(
  name: r'GlobalStat',
  id: 1782584198835057523,
  properties: {
    r'avgPointsPerSession': PropertySchema(
      id: 0,
      name: r'avgPointsPerSession',
      type: IsarType.double,
    ),
    r'bestComebackScore': PropertySchema(
      id: 1,
      name: r'bestComebackScore',
      type: IsarType.long,
    ),
    r'hugeRoundsIntake': PropertySchema(
      id: 2,
      name: r'hugeRoundsIntake',
      type: IsarType.long,
    ),
    r'lastPlayed': PropertySchema(
      id: 3,
      name: r'lastPlayed',
      type: IsarType.dateTime,
    ),
    r'maxConsecutiveWins': PropertySchema(
      id: 4,
      name: r'maxConsecutiveWins',
      type: IsarType.long,
    ),
    r'playerName': PropertySchema(
      id: 5,
      name: r'playerName',
      type: IsarType.string,
    ),
    r'secondPlaceFinishes': PropertySchema(
      id: 6,
      name: r'secondPlaceFinishes',
      type: IsarType.long,
    ),
    r'timesEliminated': PropertySchema(
      id: 7,
      name: r'timesEliminated',
      type: IsarType.long,
    ),
    r'totalPoints': PropertySchema(
      id: 8,
      name: r'totalPoints',
      type: IsarType.long,
    ),
    r'totalRoundsWon': PropertySchema(
      id: 9,
      name: r'totalRoundsWon',
      type: IsarType.long,
    ),
    r'totalSessions': PropertySchema(
      id: 10,
      name: r'totalSessions',
      type: IsarType.long,
    ),
    r'totalWins': PropertySchema(
      id: 11,
      name: r'totalWins',
      type: IsarType.long,
    ),
    r'winRate': PropertySchema(
      id: 12,
      name: r'winRate',
      type: IsarType.double,
    )
  },
  estimateSize: _globalStatEstimateSize,
  serialize: _globalStatSerialize,
  deserialize: _globalStatDeserialize,
  deserializeProp: _globalStatDeserializeProp,
  idName: r'id',
  indexes: {
    r'playerName': IndexSchema(
      id: -1058497288636602008,
      name: r'playerName',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'playerName',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _globalStatGetId,
  getLinks: _globalStatGetLinks,
  attach: _globalStatAttach,
  version: '3.1.0+1',
);

int _globalStatEstimateSize(
  GlobalStat object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.playerName.length * 3;
  return bytesCount;
}

void _globalStatSerialize(
  GlobalStat object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.avgPointsPerSession);
  writer.writeLong(offsets[1], object.bestComebackScore);
  writer.writeLong(offsets[2], object.hugeRoundsIntake);
  writer.writeDateTime(offsets[3], object.lastPlayed);
  writer.writeLong(offsets[4], object.maxConsecutiveWins);
  writer.writeString(offsets[5], object.playerName);
  writer.writeLong(offsets[6], object.secondPlaceFinishes);
  writer.writeLong(offsets[7], object.timesEliminated);
  writer.writeLong(offsets[8], object.totalPoints);
  writer.writeLong(offsets[9], object.totalRoundsWon);
  writer.writeLong(offsets[10], object.totalSessions);
  writer.writeLong(offsets[11], object.totalWins);
  writer.writeDouble(offsets[12], object.winRate);
}

GlobalStat _globalStatDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = GlobalStat();
  object.bestComebackScore = reader.readLong(offsets[1]);
  object.hugeRoundsIntake = reader.readLong(offsets[2]);
  object.id = id;
  object.lastPlayed = reader.readDateTime(offsets[3]);
  object.maxConsecutiveWins = reader.readLong(offsets[4]);
  object.playerName = reader.readString(offsets[5]);
  object.secondPlaceFinishes = reader.readLong(offsets[6]);
  object.timesEliminated = reader.readLong(offsets[7]);
  object.totalPoints = reader.readLong(offsets[8]);
  object.totalRoundsWon = reader.readLong(offsets[9]);
  object.totalSessions = reader.readLong(offsets[10]);
  object.totalWins = reader.readLong(offsets[11]);
  return object;
}

P _globalStatDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readDateTime(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readLong(offset)) as P;
    case 8:
      return (reader.readLong(offset)) as P;
    case 9:
      return (reader.readLong(offset)) as P;
    case 10:
      return (reader.readLong(offset)) as P;
    case 11:
      return (reader.readLong(offset)) as P;
    case 12:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _globalStatGetId(GlobalStat object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _globalStatGetLinks(GlobalStat object) {
  return [];
}

void _globalStatAttach(IsarCollection<dynamic> col, Id id, GlobalStat object) {
  object.id = id;
}

extension GlobalStatByIndex on IsarCollection<GlobalStat> {
  Future<GlobalStat?> getByPlayerName(String playerName) {
    return getByIndex(r'playerName', [playerName]);
  }

  GlobalStat? getByPlayerNameSync(String playerName) {
    return getByIndexSync(r'playerName', [playerName]);
  }

  Future<bool> deleteByPlayerName(String playerName) {
    return deleteByIndex(r'playerName', [playerName]);
  }

  bool deleteByPlayerNameSync(String playerName) {
    return deleteByIndexSync(r'playerName', [playerName]);
  }

  Future<List<GlobalStat?>> getAllByPlayerName(List<String> playerNameValues) {
    final values = playerNameValues.map((e) => [e]).toList();
    return getAllByIndex(r'playerName', values);
  }

  List<GlobalStat?> getAllByPlayerNameSync(List<String> playerNameValues) {
    final values = playerNameValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'playerName', values);
  }

  Future<int> deleteAllByPlayerName(List<String> playerNameValues) {
    final values = playerNameValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'playerName', values);
  }

  int deleteAllByPlayerNameSync(List<String> playerNameValues) {
    final values = playerNameValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'playerName', values);
  }

  Future<Id> putByPlayerName(GlobalStat object) {
    return putByIndex(r'playerName', object);
  }

  Id putByPlayerNameSync(GlobalStat object, {bool saveLinks = true}) {
    return putByIndexSync(r'playerName', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByPlayerName(List<GlobalStat> objects) {
    return putAllByIndex(r'playerName', objects);
  }

  List<Id> putAllByPlayerNameSync(List<GlobalStat> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'playerName', objects, saveLinks: saveLinks);
  }
}

extension GlobalStatQueryWhereSort
    on QueryBuilder<GlobalStat, GlobalStat, QWhere> {
  QueryBuilder<GlobalStat, GlobalStat, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension GlobalStatQueryWhere
    on QueryBuilder<GlobalStat, GlobalStat, QWhereClause> {
  QueryBuilder<GlobalStat, GlobalStat, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<GlobalStat, GlobalStat, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterWhereClause> playerNameEqualTo(
      String playerName) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'playerName',
        value: [playerName],
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterWhereClause> playerNameNotEqualTo(
      String playerName) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'playerName',
              lower: [],
              upper: [playerName],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'playerName',
              lower: [playerName],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'playerName',
              lower: [playerName],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'playerName',
              lower: [],
              upper: [playerName],
              includeUpper: false,
            ));
      }
    });
  }
}

extension GlobalStatQueryFilter
    on QueryBuilder<GlobalStat, GlobalStat, QFilterCondition> {
  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      avgPointsPerSessionEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'avgPointsPerSession',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      avgPointsPerSessionGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'avgPointsPerSession',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      avgPointsPerSessionLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'avgPointsPerSession',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      avgPointsPerSessionBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'avgPointsPerSession',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      bestComebackScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bestComebackScore',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      bestComebackScoreGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'bestComebackScore',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      bestComebackScoreLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'bestComebackScore',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      bestComebackScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'bestComebackScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      hugeRoundsIntakeEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'hugeRoundsIntake',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      hugeRoundsIntakeGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'hugeRoundsIntake',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      hugeRoundsIntakeLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'hugeRoundsIntake',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      hugeRoundsIntakeBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'hugeRoundsIntake',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition> lastPlayedEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastPlayed',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      lastPlayedGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastPlayed',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      lastPlayedLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastPlayed',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition> lastPlayedBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastPlayed',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      maxConsecutiveWinsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'maxConsecutiveWins',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      maxConsecutiveWinsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'maxConsecutiveWins',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      maxConsecutiveWinsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'maxConsecutiveWins',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      maxConsecutiveWinsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'maxConsecutiveWins',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition> playerNameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'playerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      playerNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'playerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      playerNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'playerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition> playerNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'playerName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      playerNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'playerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      playerNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'playerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      playerNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'playerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition> playerNameMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'playerName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      playerNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'playerName',
        value: '',
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      playerNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'playerName',
        value: '',
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      secondPlaceFinishesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'secondPlaceFinishes',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      secondPlaceFinishesGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'secondPlaceFinishes',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      secondPlaceFinishesLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'secondPlaceFinishes',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      secondPlaceFinishesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'secondPlaceFinishes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      timesEliminatedEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'timesEliminated',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      timesEliminatedGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'timesEliminated',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      timesEliminatedLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'timesEliminated',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      timesEliminatedBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'timesEliminated',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      totalPointsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalPoints',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      totalPointsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalPoints',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      totalPointsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalPoints',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      totalPointsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalPoints',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      totalRoundsWonEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalRoundsWon',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      totalRoundsWonGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalRoundsWon',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      totalRoundsWonLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalRoundsWon',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      totalRoundsWonBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalRoundsWon',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      totalSessionsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalSessions',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      totalSessionsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalSessions',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      totalSessionsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalSessions',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      totalSessionsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalSessions',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition> totalWinsEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalWins',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      totalWinsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalWins',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition> totalWinsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalWins',
        value: value,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition> totalWinsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalWins',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition> winRateEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'winRate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition>
      winRateGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'winRate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition> winRateLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'winRate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterFilterCondition> winRateBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'winRate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension GlobalStatQueryObject
    on QueryBuilder<GlobalStat, GlobalStat, QFilterCondition> {}

extension GlobalStatQueryLinks
    on QueryBuilder<GlobalStat, GlobalStat, QFilterCondition> {}

extension GlobalStatQuerySortBy
    on QueryBuilder<GlobalStat, GlobalStat, QSortBy> {
  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      sortByAvgPointsPerSession() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'avgPointsPerSession', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      sortByAvgPointsPerSessionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'avgPointsPerSession', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> sortByBestComebackScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bestComebackScore', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      sortByBestComebackScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bestComebackScore', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> sortByHugeRoundsIntake() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hugeRoundsIntake', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      sortByHugeRoundsIntakeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hugeRoundsIntake', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> sortByLastPlayed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastPlayed', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> sortByLastPlayedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastPlayed', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      sortByMaxConsecutiveWins() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxConsecutiveWins', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      sortByMaxConsecutiveWinsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxConsecutiveWins', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> sortByPlayerName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'playerName', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> sortByPlayerNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'playerName', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      sortBySecondPlaceFinishes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'secondPlaceFinishes', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      sortBySecondPlaceFinishesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'secondPlaceFinishes', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> sortByTimesEliminated() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timesEliminated', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      sortByTimesEliminatedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timesEliminated', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> sortByTotalPoints() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalPoints', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> sortByTotalPointsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalPoints', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> sortByTotalRoundsWon() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalRoundsWon', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      sortByTotalRoundsWonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalRoundsWon', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> sortByTotalSessions() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalSessions', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> sortByTotalSessionsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalSessions', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> sortByTotalWins() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalWins', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> sortByTotalWinsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalWins', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> sortByWinRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'winRate', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> sortByWinRateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'winRate', Sort.desc);
    });
  }
}

extension GlobalStatQuerySortThenBy
    on QueryBuilder<GlobalStat, GlobalStat, QSortThenBy> {
  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      thenByAvgPointsPerSession() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'avgPointsPerSession', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      thenByAvgPointsPerSessionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'avgPointsPerSession', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByBestComebackScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bestComebackScore', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      thenByBestComebackScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bestComebackScore', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByHugeRoundsIntake() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hugeRoundsIntake', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      thenByHugeRoundsIntakeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hugeRoundsIntake', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByLastPlayed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastPlayed', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByLastPlayedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastPlayed', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      thenByMaxConsecutiveWins() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxConsecutiveWins', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      thenByMaxConsecutiveWinsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxConsecutiveWins', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByPlayerName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'playerName', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByPlayerNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'playerName', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      thenBySecondPlaceFinishes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'secondPlaceFinishes', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      thenBySecondPlaceFinishesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'secondPlaceFinishes', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByTimesEliminated() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timesEliminated', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      thenByTimesEliminatedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timesEliminated', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByTotalPoints() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalPoints', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByTotalPointsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalPoints', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByTotalRoundsWon() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalRoundsWon', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy>
      thenByTotalRoundsWonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalRoundsWon', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByTotalSessions() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalSessions', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByTotalSessionsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalSessions', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByTotalWins() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalWins', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByTotalWinsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalWins', Sort.desc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByWinRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'winRate', Sort.asc);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QAfterSortBy> thenByWinRateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'winRate', Sort.desc);
    });
  }
}

extension GlobalStatQueryWhereDistinct
    on QueryBuilder<GlobalStat, GlobalStat, QDistinct> {
  QueryBuilder<GlobalStat, GlobalStat, QDistinct>
      distinctByAvgPointsPerSession() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'avgPointsPerSession');
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QDistinct>
      distinctByBestComebackScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'bestComebackScore');
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QDistinct> distinctByHugeRoundsIntake() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'hugeRoundsIntake');
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QDistinct> distinctByLastPlayed() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastPlayed');
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QDistinct>
      distinctByMaxConsecutiveWins() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'maxConsecutiveWins');
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QDistinct> distinctByPlayerName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'playerName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QDistinct>
      distinctBySecondPlaceFinishes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'secondPlaceFinishes');
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QDistinct> distinctByTimesEliminated() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'timesEliminated');
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QDistinct> distinctByTotalPoints() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalPoints');
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QDistinct> distinctByTotalRoundsWon() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalRoundsWon');
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QDistinct> distinctByTotalSessions() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalSessions');
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QDistinct> distinctByTotalWins() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalWins');
    });
  }

  QueryBuilder<GlobalStat, GlobalStat, QDistinct> distinctByWinRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'winRate');
    });
  }
}

extension GlobalStatQueryProperty
    on QueryBuilder<GlobalStat, GlobalStat, QQueryProperty> {
  QueryBuilder<GlobalStat, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<GlobalStat, double, QQueryOperations>
      avgPointsPerSessionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'avgPointsPerSession');
    });
  }

  QueryBuilder<GlobalStat, int, QQueryOperations> bestComebackScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bestComebackScore');
    });
  }

  QueryBuilder<GlobalStat, int, QQueryOperations> hugeRoundsIntakeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'hugeRoundsIntake');
    });
  }

  QueryBuilder<GlobalStat, DateTime, QQueryOperations> lastPlayedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastPlayed');
    });
  }

  QueryBuilder<GlobalStat, int, QQueryOperations> maxConsecutiveWinsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'maxConsecutiveWins');
    });
  }

  QueryBuilder<GlobalStat, String, QQueryOperations> playerNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'playerName');
    });
  }

  QueryBuilder<GlobalStat, int, QQueryOperations>
      secondPlaceFinishesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'secondPlaceFinishes');
    });
  }

  QueryBuilder<GlobalStat, int, QQueryOperations> timesEliminatedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'timesEliminated');
    });
  }

  QueryBuilder<GlobalStat, int, QQueryOperations> totalPointsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalPoints');
    });
  }

  QueryBuilder<GlobalStat, int, QQueryOperations> totalRoundsWonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalRoundsWon');
    });
  }

  QueryBuilder<GlobalStat, int, QQueryOperations> totalSessionsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalSessions');
    });
  }

  QueryBuilder<GlobalStat, int, QQueryOperations> totalWinsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalWins');
    });
  }

  QueryBuilder<GlobalStat, double, QQueryOperations> winRateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'winRate');
    });
  }
}
