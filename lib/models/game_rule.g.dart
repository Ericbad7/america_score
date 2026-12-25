// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_rule.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetGameRuleCollection on Isar {
  IsarCollection<GameRule> get gameRules => this.collection();
}

const GameRuleSchema = CollectionSchema(
  name: r'GameRule',
  id: -8337127546663323421,
  properties: {
    r'aceSpadesValue': PropertySchema(
      id: 0,
      name: r'aceSpadesValue',
      type: IsarType.long,
    ),
    r'aceValue': PropertySchema(
      id: 1,
      name: r'aceValue',
      type: IsarType.long,
    ),
    r'bonusEnabled': PropertySchema(
      id: 2,
      name: r'bonusEnabled',
      type: IsarType.bool,
    ),
    r'bonusValue': PropertySchema(
      id: 3,
      name: r'bonusValue',
      type: IsarType.long,
    ),
    r'card10SpadesValue': PropertySchema(
      id: 4,
      name: r'card10SpadesValue',
      type: IsarType.long,
    ),
    r'card10Value': PropertySchema(
      id: 5,
      name: r'card10Value',
      type: IsarType.long,
    ),
    r'card2SpadesValue': PropertySchema(
      id: 6,
      name: r'card2SpadesValue',
      type: IsarType.long,
    ),
    r'card2Value': PropertySchema(
      id: 7,
      name: r'card2Value',
      type: IsarType.long,
    ),
    r'card3SpadesValue': PropertySchema(
      id: 8,
      name: r'card3SpadesValue',
      type: IsarType.long,
    ),
    r'card3Value': PropertySchema(
      id: 9,
      name: r'card3Value',
      type: IsarType.long,
    ),
    r'card4SpadesValue': PropertySchema(
      id: 10,
      name: r'card4SpadesValue',
      type: IsarType.long,
    ),
    r'card4Value': PropertySchema(
      id: 11,
      name: r'card4Value',
      type: IsarType.long,
    ),
    r'card5SpadesValue': PropertySchema(
      id: 12,
      name: r'card5SpadesValue',
      type: IsarType.long,
    ),
    r'card5Value': PropertySchema(
      id: 13,
      name: r'card5Value',
      type: IsarType.long,
    ),
    r'card6SpadesValue': PropertySchema(
      id: 14,
      name: r'card6SpadesValue',
      type: IsarType.long,
    ),
    r'card6Value': PropertySchema(
      id: 15,
      name: r'card6Value',
      type: IsarType.long,
    ),
    r'card7SpadesValue': PropertySchema(
      id: 16,
      name: r'card7SpadesValue',
      type: IsarType.long,
    ),
    r'card7Value': PropertySchema(
      id: 17,
      name: r'card7Value',
      type: IsarType.long,
    ),
    r'card8SpadesValue': PropertySchema(
      id: 18,
      name: r'card8SpadesValue',
      type: IsarType.long,
    ),
    r'card8Value': PropertySchema(
      id: 19,
      name: r'card8Value',
      type: IsarType.long,
    ),
    r'card9SpadesValue': PropertySchema(
      id: 20,
      name: r'card9SpadesValue',
      type: IsarType.long,
    ),
    r'card9Value': PropertySchema(
      id: 21,
      name: r'card9Value',
      type: IsarType.long,
    ),
    r'consecutiveWinsThreshold': PropertySchema(
      id: 22,
      name: r'consecutiveWinsThreshold',
      type: IsarType.long,
    ),
    r'isProfile': PropertySchema(
      id: 23,
      name: r'isProfile',
      type: IsarType.bool,
    ),
    r'jackSpadesValue': PropertySchema(
      id: 24,
      name: r'jackSpadesValue',
      type: IsarType.long,
    ),
    r'jackValue': PropertySchema(
      id: 25,
      name: r'jackValue',
      type: IsarType.long,
    ),
    r'jokerEnabled': PropertySchema(
      id: 26,
      name: r'jokerEnabled',
      type: IsarType.bool,
    ),
    r'jokerValue': PropertySchema(
      id: 27,
      name: r'jokerValue',
      type: IsarType.long,
    ),
    r'kingSpadesValue': PropertySchema(
      id: 28,
      name: r'kingSpadesValue',
      type: IsarType.long,
    ),
    r'kingValue': PropertySchema(
      id: 29,
      name: r'kingValue',
      type: IsarType.long,
    ),
    r'mode': PropertySchema(
      id: 30,
      name: r'mode',
      type: IsarType.byte,
      enumMap: _GameRulemodeEnumValueMap,
    ),
    r'name': PropertySchema(
      id: 31,
      name: r'name',
      type: IsarType.string,
    ),
    r'newPlayerPenalty': PropertySchema(
      id: 32,
      name: r'newPlayerPenalty',
      type: IsarType.long,
    ),
    r'queenSpadesValue': PropertySchema(
      id: 33,
      name: r'queenSpadesValue',
      type: IsarType.long,
    ),
    r'queenValue': PropertySchema(
      id: 34,
      name: r'queenValue',
      type: IsarType.long,
    ),
    r'quota': PropertySchema(
      id: 35,
      name: r'quota',
      type: IsarType.long,
    ),
    r'voiceEnabled': PropertySchema(
      id: 36,
      name: r'voiceEnabled',
      type: IsarType.bool,
    )
  },
  estimateSize: _gameRuleEstimateSize,
  serialize: _gameRuleSerialize,
  deserialize: _gameRuleDeserialize,
  deserializeProp: _gameRuleDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _gameRuleGetId,
  getLinks: _gameRuleGetLinks,
  attach: _gameRuleAttach,
  version: '3.1.0+1',
);

int _gameRuleEstimateSize(
  GameRule object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.name.length * 3;
  return bytesCount;
}

void _gameRuleSerialize(
  GameRule object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.aceSpadesValue);
  writer.writeLong(offsets[1], object.aceValue);
  writer.writeBool(offsets[2], object.bonusEnabled);
  writer.writeLong(offsets[3], object.bonusValue);
  writer.writeLong(offsets[4], object.card10SpadesValue);
  writer.writeLong(offsets[5], object.card10Value);
  writer.writeLong(offsets[6], object.card2SpadesValue);
  writer.writeLong(offsets[7], object.card2Value);
  writer.writeLong(offsets[8], object.card3SpadesValue);
  writer.writeLong(offsets[9], object.card3Value);
  writer.writeLong(offsets[10], object.card4SpadesValue);
  writer.writeLong(offsets[11], object.card4Value);
  writer.writeLong(offsets[12], object.card5SpadesValue);
  writer.writeLong(offsets[13], object.card5Value);
  writer.writeLong(offsets[14], object.card6SpadesValue);
  writer.writeLong(offsets[15], object.card6Value);
  writer.writeLong(offsets[16], object.card7SpadesValue);
  writer.writeLong(offsets[17], object.card7Value);
  writer.writeLong(offsets[18], object.card8SpadesValue);
  writer.writeLong(offsets[19], object.card8Value);
  writer.writeLong(offsets[20], object.card9SpadesValue);
  writer.writeLong(offsets[21], object.card9Value);
  writer.writeLong(offsets[22], object.consecutiveWinsThreshold);
  writer.writeBool(offsets[23], object.isProfile);
  writer.writeLong(offsets[24], object.jackSpadesValue);
  writer.writeLong(offsets[25], object.jackValue);
  writer.writeBool(offsets[26], object.jokerEnabled);
  writer.writeLong(offsets[27], object.jokerValue);
  writer.writeLong(offsets[28], object.kingSpadesValue);
  writer.writeLong(offsets[29], object.kingValue);
  writer.writeByte(offsets[30], object.mode.index);
  writer.writeString(offsets[31], object.name);
  writer.writeLong(offsets[32], object.newPlayerPenalty);
  writer.writeLong(offsets[33], object.queenSpadesValue);
  writer.writeLong(offsets[34], object.queenValue);
  writer.writeLong(offsets[35], object.quota);
  writer.writeBool(offsets[36], object.voiceEnabled);
}

GameRule _gameRuleDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = GameRule();
  object.aceSpadesValue = reader.readLong(offsets[0]);
  object.aceValue = reader.readLong(offsets[1]);
  object.bonusEnabled = reader.readBool(offsets[2]);
  object.bonusValue = reader.readLong(offsets[3]);
  object.card10SpadesValue = reader.readLong(offsets[4]);
  object.card10Value = reader.readLong(offsets[5]);
  object.card2SpadesValue = reader.readLong(offsets[6]);
  object.card2Value = reader.readLong(offsets[7]);
  object.card3SpadesValue = reader.readLong(offsets[8]);
  object.card3Value = reader.readLong(offsets[9]);
  object.card4SpadesValue = reader.readLong(offsets[10]);
  object.card4Value = reader.readLong(offsets[11]);
  object.card5SpadesValue = reader.readLong(offsets[12]);
  object.card5Value = reader.readLong(offsets[13]);
  object.card6SpadesValue = reader.readLong(offsets[14]);
  object.card6Value = reader.readLong(offsets[15]);
  object.card7SpadesValue = reader.readLong(offsets[16]);
  object.card7Value = reader.readLong(offsets[17]);
  object.card8SpadesValue = reader.readLong(offsets[18]);
  object.card8Value = reader.readLong(offsets[19]);
  object.card9SpadesValue = reader.readLong(offsets[20]);
  object.card9Value = reader.readLong(offsets[21]);
  object.consecutiveWinsThreshold = reader.readLong(offsets[22]);
  object.id = id;
  object.isProfile = reader.readBool(offsets[23]);
  object.jackSpadesValue = reader.readLong(offsets[24]);
  object.jackValue = reader.readLong(offsets[25]);
  object.jokerEnabled = reader.readBool(offsets[26]);
  object.jokerValue = reader.readLong(offsets[27]);
  object.kingSpadesValue = reader.readLong(offsets[28]);
  object.kingValue = reader.readLong(offsets[29]);
  object.mode = _GameRulemodeValueEnumMap[reader.readByteOrNull(offsets[30])] ??
      GameMode.winCount;
  object.name = reader.readString(offsets[31]);
  object.newPlayerPenalty = reader.readLong(offsets[32]);
  object.queenSpadesValue = reader.readLong(offsets[33]);
  object.queenValue = reader.readLong(offsets[34]);
  object.quota = reader.readLongOrNull(offsets[35]);
  object.voiceEnabled = reader.readBool(offsets[36]);
  return object;
}

P _gameRuleDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readBool(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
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
      return (reader.readLong(offset)) as P;
    case 13:
      return (reader.readLong(offset)) as P;
    case 14:
      return (reader.readLong(offset)) as P;
    case 15:
      return (reader.readLong(offset)) as P;
    case 16:
      return (reader.readLong(offset)) as P;
    case 17:
      return (reader.readLong(offset)) as P;
    case 18:
      return (reader.readLong(offset)) as P;
    case 19:
      return (reader.readLong(offset)) as P;
    case 20:
      return (reader.readLong(offset)) as P;
    case 21:
      return (reader.readLong(offset)) as P;
    case 22:
      return (reader.readLong(offset)) as P;
    case 23:
      return (reader.readBool(offset)) as P;
    case 24:
      return (reader.readLong(offset)) as P;
    case 25:
      return (reader.readLong(offset)) as P;
    case 26:
      return (reader.readBool(offset)) as P;
    case 27:
      return (reader.readLong(offset)) as P;
    case 28:
      return (reader.readLong(offset)) as P;
    case 29:
      return (reader.readLong(offset)) as P;
    case 30:
      return (_GameRulemodeValueEnumMap[reader.readByteOrNull(offset)] ??
          GameMode.winCount) as P;
    case 31:
      return (reader.readString(offset)) as P;
    case 32:
      return (reader.readLong(offset)) as P;
    case 33:
      return (reader.readLong(offset)) as P;
    case 34:
      return (reader.readLong(offset)) as P;
    case 35:
      return (reader.readLongOrNull(offset)) as P;
    case 36:
      return (reader.readBool(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _GameRulemodeEnumValueMap = {
  'winCount': 0,
  'pointsCumul': 1,
};
const _GameRulemodeValueEnumMap = {
  0: GameMode.winCount,
  1: GameMode.pointsCumul,
};

Id _gameRuleGetId(GameRule object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _gameRuleGetLinks(GameRule object) {
  return [];
}

void _gameRuleAttach(IsarCollection<dynamic> col, Id id, GameRule object) {
  object.id = id;
}

extension GameRuleQueryWhereSort on QueryBuilder<GameRule, GameRule, QWhere> {
  QueryBuilder<GameRule, GameRule, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension GameRuleQueryWhere on QueryBuilder<GameRule, GameRule, QWhereClause> {
  QueryBuilder<GameRule, GameRule, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<GameRule, GameRule, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterWhereClause> idBetween(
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

extension GameRuleQueryFilter
    on QueryBuilder<GameRule, GameRule, QFilterCondition> {
  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> aceSpadesValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'aceSpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      aceSpadesValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'aceSpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      aceSpadesValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'aceSpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> aceSpadesValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'aceSpadesValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> aceValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'aceValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> aceValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'aceValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> aceValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'aceValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> aceValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'aceValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> bonusEnabledEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bonusEnabled',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> bonusValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bonusValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> bonusValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'bonusValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> bonusValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'bonusValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> bonusValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'bonusValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card10SpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card10SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card10SpadesValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card10SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card10SpadesValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card10SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card10SpadesValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card10SpadesValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card10ValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card10Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card10ValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card10Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card10ValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card10Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card10ValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card10Value',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card2SpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card2SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card2SpadesValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card2SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card2SpadesValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card2SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card2SpadesValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card2SpadesValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card2ValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card2Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card2ValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card2Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card2ValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card2Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card2ValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card2Value',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card3SpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card3SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card3SpadesValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card3SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card3SpadesValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card3SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card3SpadesValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card3SpadesValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card3ValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card3Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card3ValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card3Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card3ValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card3Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card3ValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card3Value',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card4SpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card4SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card4SpadesValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card4SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card4SpadesValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card4SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card4SpadesValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card4SpadesValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card4ValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card4Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card4ValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card4Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card4ValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card4Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card4ValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card4Value',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card5SpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card5SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card5SpadesValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card5SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card5SpadesValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card5SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card5SpadesValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card5SpadesValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card5ValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card5Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card5ValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card5Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card5ValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card5Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card5ValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card5Value',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card6SpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card6SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card6SpadesValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card6SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card6SpadesValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card6SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card6SpadesValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card6SpadesValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card6ValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card6Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card6ValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card6Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card6ValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card6Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card6ValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card6Value',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card7SpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card7SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card7SpadesValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card7SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card7SpadesValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card7SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card7SpadesValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card7SpadesValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card7ValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card7Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card7ValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card7Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card7ValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card7Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card7ValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card7Value',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card8SpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card8SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card8SpadesValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card8SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card8SpadesValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card8SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card8SpadesValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card8SpadesValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card8ValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card8Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card8ValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card8Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card8ValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card8Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card8ValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card8Value',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card9SpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card9SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card9SpadesValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card9SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card9SpadesValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card9SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      card9SpadesValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card9SpadesValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card9ValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card9Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card9ValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'card9Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card9ValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'card9Value',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> card9ValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'card9Value',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      consecutiveWinsThresholdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'consecutiveWinsThreshold',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      consecutiveWinsThresholdGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'consecutiveWinsThreshold',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      consecutiveWinsThresholdLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'consecutiveWinsThreshold',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      consecutiveWinsThresholdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'consecutiveWinsThreshold',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> idBetween(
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

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> isProfileEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isProfile',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      jackSpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'jackSpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      jackSpadesValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'jackSpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      jackSpadesValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'jackSpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      jackSpadesValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'jackSpadesValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> jackValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'jackValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> jackValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'jackValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> jackValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'jackValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> jackValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'jackValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> jokerEnabledEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'jokerEnabled',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> jokerValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'jokerValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> jokerValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'jokerValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> jokerValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'jokerValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> jokerValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'jokerValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      kingSpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'kingSpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      kingSpadesValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'kingSpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      kingSpadesValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'kingSpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      kingSpadesValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'kingSpadesValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> kingValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'kingValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> kingValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'kingValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> kingValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'kingValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> kingValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'kingValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> modeEqualTo(
      GameMode value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mode',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> modeGreaterThan(
    GameMode value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'mode',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> modeLessThan(
    GameMode value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'mode',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> modeBetween(
    GameMode lower,
    GameMode upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'mode',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> nameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'name',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> nameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> nameContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> nameMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'name',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      newPlayerPenaltyEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'newPlayerPenalty',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      newPlayerPenaltyGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'newPlayerPenalty',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      newPlayerPenaltyLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'newPlayerPenalty',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      newPlayerPenaltyBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'newPlayerPenalty',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      queenSpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'queenSpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      queenSpadesValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'queenSpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      queenSpadesValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'queenSpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition>
      queenSpadesValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'queenSpadesValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> queenValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'queenValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> queenValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'queenValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> queenValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'queenValue',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> queenValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'queenValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> quotaIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'quota',
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> quotaIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'quota',
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> quotaEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'quota',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> quotaGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'quota',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> quotaLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'quota',
        value: value,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> quotaBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'quota',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterFilterCondition> voiceEnabledEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'voiceEnabled',
        value: value,
      ));
    });
  }
}

extension GameRuleQueryObject
    on QueryBuilder<GameRule, GameRule, QFilterCondition> {}

extension GameRuleQueryLinks
    on QueryBuilder<GameRule, GameRule, QFilterCondition> {}

extension GameRuleQuerySortBy on QueryBuilder<GameRule, GameRule, QSortBy> {
  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByAceSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'aceSpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByAceSpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'aceSpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByAceValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'aceValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByAceValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'aceValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByBonusEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bonusEnabled', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByBonusEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bonusEnabled', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByBonusValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bonusValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByBonusValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bonusValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard10SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card10SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard10SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card10SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard10Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card10Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard10ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card10Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard2SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card2SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard2SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card2SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard2Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card2Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard2ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card2Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard3SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card3SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard3SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card3SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard3Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card3Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard3ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card3Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard4SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card4SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard4SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card4SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard4Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card4Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard4ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card4Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard5SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card5SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard5SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card5SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard5Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card5Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard5ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card5Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard6SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card6SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard6SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card6SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard6Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card6Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard6ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card6Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard7SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card7SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard7SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card7SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard7Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card7Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard7ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card7Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard8SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card8SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard8SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card8SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard8Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card8Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard8ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card8Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard9SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card9SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard9SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card9SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard9Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card9Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByCard9ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card9Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy>
      sortByConsecutiveWinsThreshold() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'consecutiveWinsThreshold', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy>
      sortByConsecutiveWinsThresholdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'consecutiveWinsThreshold', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByIsProfile() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isProfile', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByIsProfileDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isProfile', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByJackSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jackSpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByJackSpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jackSpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByJackValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jackValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByJackValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jackValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByJokerEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jokerEnabled', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByJokerEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jokerEnabled', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByJokerValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jokerValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByJokerValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jokerValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByKingSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kingSpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByKingSpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kingSpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByKingValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kingValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByKingValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kingValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mode', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByModeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mode', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByNewPlayerPenalty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'newPlayerPenalty', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByNewPlayerPenaltyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'newPlayerPenalty', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByQueenSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queenSpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByQueenSpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queenSpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByQueenValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queenValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByQueenValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queenValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByQuota() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quota', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByQuotaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quota', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByVoiceEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'voiceEnabled', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> sortByVoiceEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'voiceEnabled', Sort.desc);
    });
  }
}

extension GameRuleQuerySortThenBy
    on QueryBuilder<GameRule, GameRule, QSortThenBy> {
  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByAceSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'aceSpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByAceSpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'aceSpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByAceValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'aceValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByAceValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'aceValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByBonusEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bonusEnabled', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByBonusEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bonusEnabled', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByBonusValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bonusValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByBonusValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bonusValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard10SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card10SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard10SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card10SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard10Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card10Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard10ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card10Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard2SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card2SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard2SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card2SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard2Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card2Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard2ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card2Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard3SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card3SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard3SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card3SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard3Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card3Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard3ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card3Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard4SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card4SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard4SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card4SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard4Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card4Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard4ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card4Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard5SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card5SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard5SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card5SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard5Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card5Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard5ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card5Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard6SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card6SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard6SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card6SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard6Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card6Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard6ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card6Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard7SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card7SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard7SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card7SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard7Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card7Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard7ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card7Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard8SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card8SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard8SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card8SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard8Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card8Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard8ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card8Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard9SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card9SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard9SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card9SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard9Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card9Value', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByCard9ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card9Value', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy>
      thenByConsecutiveWinsThreshold() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'consecutiveWinsThreshold', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy>
      thenByConsecutiveWinsThresholdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'consecutiveWinsThreshold', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByIsProfile() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isProfile', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByIsProfileDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isProfile', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByJackSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jackSpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByJackSpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jackSpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByJackValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jackValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByJackValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jackValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByJokerEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jokerEnabled', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByJokerEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jokerEnabled', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByJokerValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jokerValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByJokerValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jokerValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByKingSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kingSpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByKingSpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kingSpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByKingValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kingValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByKingValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kingValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mode', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByModeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'mode', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByNewPlayerPenalty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'newPlayerPenalty', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByNewPlayerPenaltyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'newPlayerPenalty', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByQueenSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queenSpadesValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByQueenSpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queenSpadesValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByQueenValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queenValue', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByQueenValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queenValue', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByQuota() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quota', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByQuotaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quota', Sort.desc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByVoiceEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'voiceEnabled', Sort.asc);
    });
  }

  QueryBuilder<GameRule, GameRule, QAfterSortBy> thenByVoiceEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'voiceEnabled', Sort.desc);
    });
  }
}

extension GameRuleQueryWhereDistinct
    on QueryBuilder<GameRule, GameRule, QDistinct> {
  QueryBuilder<GameRule, GameRule, QDistinct> distinctByAceSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'aceSpadesValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByAceValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'aceValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByBonusEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'bonusEnabled');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByBonusValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'bonusValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard10SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card10SpadesValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard10Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card10Value');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard2SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card2SpadesValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard2Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card2Value');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard3SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card3SpadesValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard3Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card3Value');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard4SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card4SpadesValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard4Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card4Value');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard5SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card5SpadesValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard5Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card5Value');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard6SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card6SpadesValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard6Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card6Value');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard7SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card7SpadesValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard7Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card7Value');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard8SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card8SpadesValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard8Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card8Value');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard9SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card9SpadesValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByCard9Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card9Value');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct>
      distinctByConsecutiveWinsThreshold() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'consecutiveWinsThreshold');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByIsProfile() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isProfile');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByJackSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'jackSpadesValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByJackValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'jackValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByJokerEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'jokerEnabled');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByJokerValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'jokerValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByKingSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kingSpadesValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByKingValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kingValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mode');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByNewPlayerPenalty() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'newPlayerPenalty');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByQueenSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'queenSpadesValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByQueenValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'queenValue');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByQuota() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'quota');
    });
  }

  QueryBuilder<GameRule, GameRule, QDistinct> distinctByVoiceEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'voiceEnabled');
    });
  }
}

extension GameRuleQueryProperty
    on QueryBuilder<GameRule, GameRule, QQueryProperty> {
  QueryBuilder<GameRule, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> aceSpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'aceSpadesValue');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> aceValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'aceValue');
    });
  }

  QueryBuilder<GameRule, bool, QQueryOperations> bonusEnabledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bonusEnabled');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> bonusValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bonusValue');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card10SpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card10SpadesValue');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card10ValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card10Value');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card2SpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card2SpadesValue');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card2ValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card2Value');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card3SpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card3SpadesValue');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card3ValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card3Value');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card4SpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card4SpadesValue');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card4ValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card4Value');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card5SpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card5SpadesValue');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card5ValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card5Value');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card6SpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card6SpadesValue');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card6ValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card6Value');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card7SpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card7SpadesValue');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card7ValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card7Value');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card8SpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card8SpadesValue');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card8ValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card8Value');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card9SpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card9SpadesValue');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> card9ValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card9Value');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations>
      consecutiveWinsThresholdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'consecutiveWinsThreshold');
    });
  }

  QueryBuilder<GameRule, bool, QQueryOperations> isProfileProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isProfile');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> jackSpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'jackSpadesValue');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> jackValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'jackValue');
    });
  }

  QueryBuilder<GameRule, bool, QQueryOperations> jokerEnabledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'jokerEnabled');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> jokerValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'jokerValue');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> kingSpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kingSpadesValue');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> kingValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kingValue');
    });
  }

  QueryBuilder<GameRule, GameMode, QQueryOperations> modeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mode');
    });
  }

  QueryBuilder<GameRule, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> newPlayerPenaltyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'newPlayerPenalty');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> queenSpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'queenSpadesValue');
    });
  }

  QueryBuilder<GameRule, int, QQueryOperations> queenValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'queenValue');
    });
  }

  QueryBuilder<GameRule, int?, QQueryOperations> quotaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'quota');
    });
  }

  QueryBuilder<GameRule, bool, QQueryOperations> voiceEnabledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'voiceEnabled');
    });
  }
}
