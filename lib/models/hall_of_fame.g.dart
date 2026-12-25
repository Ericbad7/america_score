// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hall_of_fame.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetHallOfFameCollection on Isar {
  IsarCollection<HallOfFame> get hallOfFames => this.collection();
}

const HallOfFameSchema = CollectionSchema(
  name: r'HallOfFame',
  id: -1306579902653182110,
  properties: {
    r'invincibleDate': PropertySchema(
      id: 0,
      name: r'invincibleDate',
      type: IsarType.dateTime,
    ),
    r'invinciblePlayerName': PropertySchema(
      id: 1,
      name: r'invinciblePlayerName',
      type: IsarType.string,
    ),
    r'lastSurvivorDate': PropertySchema(
      id: 2,
      name: r'lastSurvivorDate',
      type: IsarType.dateTime,
    ),
    r'lastSurvivorName': PropertySchema(
      id: 3,
      name: r'lastSurvivorName',
      type: IsarType.string,
    ),
    r'longestMatchDate': PropertySchema(
      id: 4,
      name: r'longestMatchDate',
      type: IsarType.dateTime,
    ),
    r'longestMatchRounds': PropertySchema(
      id: 5,
      name: r'longestMatchRounds',
      type: IsarType.long,
    ),
    r'maxConsecutiveWinsAllTime': PropertySchema(
      id: 6,
      name: r'maxConsecutiveWinsAllTime',
      type: IsarType.long,
    ),
    r'maxPointsDate': PropertySchema(
      id: 7,
      name: r'maxPointsDate',
      type: IsarType.dateTime,
    ),
    r'maxPointsInOneRound': PropertySchema(
      id: 8,
      name: r'maxPointsInOneRound',
      type: IsarType.long,
    ),
    r'maxPointsPlayerName': PropertySchema(
      id: 9,
      name: r'maxPointsPlayerName',
      type: IsarType.string,
    )
  },
  estimateSize: _hallOfFameEstimateSize,
  serialize: _hallOfFameSerialize,
  deserialize: _hallOfFameDeserialize,
  deserializeProp: _hallOfFameDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _hallOfFameGetId,
  getLinks: _hallOfFameGetLinks,
  attach: _hallOfFameAttach,
  version: '3.1.0+1',
);

int _hallOfFameEstimateSize(
  HallOfFame object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.invinciblePlayerName;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.lastSurvivorName;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.maxPointsPlayerName;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _hallOfFameSerialize(
  HallOfFame object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.invincibleDate);
  writer.writeString(offsets[1], object.invinciblePlayerName);
  writer.writeDateTime(offsets[2], object.lastSurvivorDate);
  writer.writeString(offsets[3], object.lastSurvivorName);
  writer.writeDateTime(offsets[4], object.longestMatchDate);
  writer.writeLong(offsets[5], object.longestMatchRounds);
  writer.writeLong(offsets[6], object.maxConsecutiveWinsAllTime);
  writer.writeDateTime(offsets[7], object.maxPointsDate);
  writer.writeLong(offsets[8], object.maxPointsInOneRound);
  writer.writeString(offsets[9], object.maxPointsPlayerName);
}

HallOfFame _hallOfFameDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = HallOfFame();
  object.id = id;
  object.invincibleDate = reader.readDateTimeOrNull(offsets[0]);
  object.invinciblePlayerName = reader.readStringOrNull(offsets[1]);
  object.lastSurvivorDate = reader.readDateTimeOrNull(offsets[2]);
  object.lastSurvivorName = reader.readStringOrNull(offsets[3]);
  object.longestMatchDate = reader.readDateTimeOrNull(offsets[4]);
  object.longestMatchRounds = reader.readLong(offsets[5]);
  object.maxConsecutiveWinsAllTime = reader.readLong(offsets[6]);
  object.maxPointsDate = reader.readDateTimeOrNull(offsets[7]);
  object.maxPointsInOneRound = reader.readLong(offsets[8]);
  object.maxPointsPlayerName = reader.readStringOrNull(offsets[9]);
  return object;
}

P _hallOfFameDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 8:
      return (reader.readLong(offset)) as P;
    case 9:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _hallOfFameGetId(HallOfFame object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _hallOfFameGetLinks(HallOfFame object) {
  return [];
}

void _hallOfFameAttach(IsarCollection<dynamic> col, Id id, HallOfFame object) {
  object.id = id;
}

extension HallOfFameQueryWhereSort
    on QueryBuilder<HallOfFame, HallOfFame, QWhere> {
  QueryBuilder<HallOfFame, HallOfFame, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension HallOfFameQueryWhere
    on QueryBuilder<HallOfFame, HallOfFame, QWhereClause> {
  QueryBuilder<HallOfFame, HallOfFame, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<HallOfFame, HallOfFame, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterWhereClause> idBetween(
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
}

extension HallOfFameQueryFilter
    on QueryBuilder<HallOfFame, HallOfFame, QFilterCondition> {
  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition> idBetween(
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

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invincibleDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'invincibleDate',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invincibleDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'invincibleDate',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invincibleDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'invincibleDate',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invincibleDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'invincibleDate',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invincibleDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'invincibleDate',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invincibleDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'invincibleDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invinciblePlayerNameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'invinciblePlayerName',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invinciblePlayerNameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'invinciblePlayerName',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invinciblePlayerNameEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'invinciblePlayerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invinciblePlayerNameGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'invinciblePlayerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invinciblePlayerNameLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'invinciblePlayerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invinciblePlayerNameBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'invinciblePlayerName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invinciblePlayerNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'invinciblePlayerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invinciblePlayerNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'invinciblePlayerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invinciblePlayerNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'invinciblePlayerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invinciblePlayerNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'invinciblePlayerName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invinciblePlayerNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'invinciblePlayerName',
        value: '',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      invinciblePlayerNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'invinciblePlayerName',
        value: '',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastSurvivorDate',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastSurvivorDate',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastSurvivorDate',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastSurvivorDate',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastSurvivorDate',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastSurvivorDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorNameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastSurvivorName',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorNameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastSurvivorName',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorNameEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastSurvivorName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorNameGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastSurvivorName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorNameLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastSurvivorName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorNameBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastSurvivorName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'lastSurvivorName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'lastSurvivorName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'lastSurvivorName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'lastSurvivorName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastSurvivorName',
        value: '',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      lastSurvivorNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'lastSurvivorName',
        value: '',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      longestMatchDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'longestMatchDate',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      longestMatchDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'longestMatchDate',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      longestMatchDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'longestMatchDate',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      longestMatchDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'longestMatchDate',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      longestMatchDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'longestMatchDate',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      longestMatchDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'longestMatchDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      longestMatchRoundsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'longestMatchRounds',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      longestMatchRoundsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'longestMatchRounds',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      longestMatchRoundsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'longestMatchRounds',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      longestMatchRoundsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'longestMatchRounds',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxConsecutiveWinsAllTimeEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'maxConsecutiveWinsAllTime',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxConsecutiveWinsAllTimeGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'maxConsecutiveWinsAllTime',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxConsecutiveWinsAllTimeLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'maxConsecutiveWinsAllTime',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxConsecutiveWinsAllTimeBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'maxConsecutiveWinsAllTime',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'maxPointsDate',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'maxPointsDate',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'maxPointsDate',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'maxPointsDate',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'maxPointsDate',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'maxPointsDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsInOneRoundEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'maxPointsInOneRound',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsInOneRoundGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'maxPointsInOneRound',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsInOneRoundLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'maxPointsInOneRound',
        value: value,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsInOneRoundBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'maxPointsInOneRound',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsPlayerNameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'maxPointsPlayerName',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsPlayerNameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'maxPointsPlayerName',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsPlayerNameEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'maxPointsPlayerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsPlayerNameGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'maxPointsPlayerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsPlayerNameLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'maxPointsPlayerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsPlayerNameBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'maxPointsPlayerName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsPlayerNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'maxPointsPlayerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsPlayerNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'maxPointsPlayerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsPlayerNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'maxPointsPlayerName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsPlayerNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'maxPointsPlayerName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsPlayerNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'maxPointsPlayerName',
        value: '',
      ));
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterFilterCondition>
      maxPointsPlayerNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'maxPointsPlayerName',
        value: '',
      ));
    });
  }
}

extension HallOfFameQueryObject
    on QueryBuilder<HallOfFame, HallOfFame, QFilterCondition> {}

extension HallOfFameQueryLinks
    on QueryBuilder<HallOfFame, HallOfFame, QFilterCondition> {}

extension HallOfFameQuerySortBy
    on QueryBuilder<HallOfFame, HallOfFame, QSortBy> {
  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy> sortByInvincibleDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'invincibleDate', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      sortByInvincibleDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'invincibleDate', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      sortByInvinciblePlayerName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'invinciblePlayerName', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      sortByInvinciblePlayerNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'invinciblePlayerName', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy> sortByLastSurvivorDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastSurvivorDate', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      sortByLastSurvivorDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastSurvivorDate', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy> sortByLastSurvivorName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastSurvivorName', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      sortByLastSurvivorNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastSurvivorName', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy> sortByLongestMatchDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longestMatchDate', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      sortByLongestMatchDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longestMatchDate', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      sortByLongestMatchRounds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longestMatchRounds', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      sortByLongestMatchRoundsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longestMatchRounds', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      sortByMaxConsecutiveWinsAllTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxConsecutiveWinsAllTime', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      sortByMaxConsecutiveWinsAllTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxConsecutiveWinsAllTime', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy> sortByMaxPointsDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxPointsDate', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy> sortByMaxPointsDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxPointsDate', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      sortByMaxPointsInOneRound() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxPointsInOneRound', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      sortByMaxPointsInOneRoundDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxPointsInOneRound', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      sortByMaxPointsPlayerName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxPointsPlayerName', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      sortByMaxPointsPlayerNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxPointsPlayerName', Sort.desc);
    });
  }
}

extension HallOfFameQuerySortThenBy
    on QueryBuilder<HallOfFame, HallOfFame, QSortThenBy> {
  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy> thenByInvincibleDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'invincibleDate', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      thenByInvincibleDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'invincibleDate', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      thenByInvinciblePlayerName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'invinciblePlayerName', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      thenByInvinciblePlayerNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'invinciblePlayerName', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy> thenByLastSurvivorDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastSurvivorDate', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      thenByLastSurvivorDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastSurvivorDate', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy> thenByLastSurvivorName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastSurvivorName', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      thenByLastSurvivorNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastSurvivorName', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy> thenByLongestMatchDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longestMatchDate', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      thenByLongestMatchDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longestMatchDate', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      thenByLongestMatchRounds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longestMatchRounds', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      thenByLongestMatchRoundsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longestMatchRounds', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      thenByMaxConsecutiveWinsAllTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxConsecutiveWinsAllTime', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      thenByMaxConsecutiveWinsAllTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxConsecutiveWinsAllTime', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy> thenByMaxPointsDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxPointsDate', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy> thenByMaxPointsDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxPointsDate', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      thenByMaxPointsInOneRound() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxPointsInOneRound', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      thenByMaxPointsInOneRoundDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxPointsInOneRound', Sort.desc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      thenByMaxPointsPlayerName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxPointsPlayerName', Sort.asc);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QAfterSortBy>
      thenByMaxPointsPlayerNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxPointsPlayerName', Sort.desc);
    });
  }
}

extension HallOfFameQueryWhereDistinct
    on QueryBuilder<HallOfFame, HallOfFame, QDistinct> {
  QueryBuilder<HallOfFame, HallOfFame, QDistinct> distinctByInvincibleDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'invincibleDate');
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QDistinct>
      distinctByInvinciblePlayerName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'invinciblePlayerName',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QDistinct> distinctByLastSurvivorDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastSurvivorDate');
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QDistinct> distinctByLastSurvivorName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastSurvivorName',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QDistinct> distinctByLongestMatchDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'longestMatchDate');
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QDistinct>
      distinctByLongestMatchRounds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'longestMatchRounds');
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QDistinct>
      distinctByMaxConsecutiveWinsAllTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'maxConsecutiveWinsAllTime');
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QDistinct> distinctByMaxPointsDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'maxPointsDate');
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QDistinct>
      distinctByMaxPointsInOneRound() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'maxPointsInOneRound');
    });
  }

  QueryBuilder<HallOfFame, HallOfFame, QDistinct> distinctByMaxPointsPlayerName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'maxPointsPlayerName',
          caseSensitive: caseSensitive);
    });
  }
}

extension HallOfFameQueryProperty
    on QueryBuilder<HallOfFame, HallOfFame, QQueryProperty> {
  QueryBuilder<HallOfFame, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<HallOfFame, DateTime?, QQueryOperations>
      invincibleDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'invincibleDate');
    });
  }

  QueryBuilder<HallOfFame, String?, QQueryOperations>
      invinciblePlayerNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'invinciblePlayerName');
    });
  }

  QueryBuilder<HallOfFame, DateTime?, QQueryOperations>
      lastSurvivorDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastSurvivorDate');
    });
  }

  QueryBuilder<HallOfFame, String?, QQueryOperations>
      lastSurvivorNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastSurvivorName');
    });
  }

  QueryBuilder<HallOfFame, DateTime?, QQueryOperations>
      longestMatchDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'longestMatchDate');
    });
  }

  QueryBuilder<HallOfFame, int, QQueryOperations> longestMatchRoundsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'longestMatchRounds');
    });
  }

  QueryBuilder<HallOfFame, int, QQueryOperations>
      maxConsecutiveWinsAllTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'maxConsecutiveWinsAllTime');
    });
  }

  QueryBuilder<HallOfFame, DateTime?, QQueryOperations>
      maxPointsDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'maxPointsDate');
    });
  }

  QueryBuilder<HallOfFame, int, QQueryOperations>
      maxPointsInOneRoundProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'maxPointsInOneRound');
    });
  }

  QueryBuilder<HallOfFame, String?, QQueryOperations>
      maxPointsPlayerNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'maxPointsPlayerName');
    });
  }
}
