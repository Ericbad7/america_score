// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetAppSettingsCollection on Isar {
  IsarCollection<AppSettings> get appSettings => this.collection();
}

const AppSettingsSchema = CollectionSchema(
  name: r'AppSettings',
  id: -5633561779022347008,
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
    r'card2SpadesValue': PropertySchema(
      id: 2,
      name: r'card2SpadesValue',
      type: IsarType.long,
    ),
    r'card2Value': PropertySchema(
      id: 3,
      name: r'card2Value',
      type: IsarType.long,
    ),
    r'card8SpadesValue': PropertySchema(
      id: 4,
      name: r'card8SpadesValue',
      type: IsarType.long,
    ),
    r'card8Value': PropertySchema(
      id: 5,
      name: r'card8Value',
      type: IsarType.long,
    ),
    r'defaultBonusEnabled': PropertySchema(
      id: 6,
      name: r'defaultBonusEnabled',
      type: IsarType.bool,
    ),
    r'defaultBonusValue': PropertySchema(
      id: 7,
      name: r'defaultBonusValue',
      type: IsarType.long,
    ),
    r'defaultConsecutiveWinsThreshold': PropertySchema(
      id: 8,
      name: r'defaultConsecutiveWinsThreshold',
      type: IsarType.long,
    ),
    r'defaultMode': PropertySchema(
      id: 9,
      name: r'defaultMode',
      type: IsarType.byte,
      enumMap: _AppSettingsdefaultModeEnumValueMap,
    ),
    r'defaultNewPlayerPenalty': PropertySchema(
      id: 10,
      name: r'defaultNewPlayerPenalty',
      type: IsarType.long,
    ),
    r'defaultQuota': PropertySchema(
      id: 11,
      name: r'defaultQuota',
      type: IsarType.long,
    ),
    r'hapticsEnabled': PropertySchema(
      id: 12,
      name: r'hapticsEnabled',
      type: IsarType.bool,
    ),
    r'jackSpadesValue': PropertySchema(
      id: 13,
      name: r'jackSpadesValue',
      type: IsarType.long,
    ),
    r'jackValue': PropertySchema(
      id: 14,
      name: r'jackValue',
      type: IsarType.long,
    ),
    r'jokerEnabled': PropertySchema(
      id: 15,
      name: r'jokerEnabled',
      type: IsarType.bool,
    ),
    r'jokerValue': PropertySchema(
      id: 16,
      name: r'jokerValue',
      type: IsarType.long,
    ),
    r'kingSpadesValue': PropertySchema(
      id: 17,
      name: r'kingSpadesValue',
      type: IsarType.long,
    ),
    r'kingValue': PropertySchema(
      id: 18,
      name: r'kingValue',
      type: IsarType.long,
    ),
    r'language': PropertySchema(
      id: 19,
      name: r'language',
      type: IsarType.string,
    ),
    r'queenSpadesValue': PropertySchema(
      id: 20,
      name: r'queenSpadesValue',
      type: IsarType.long,
    ),
    r'queenValue': PropertySchema(
      id: 21,
      name: r'queenValue',
      type: IsarType.long,
    ),
    r'voiceEnabled': PropertySchema(
      id: 22,
      name: r'voiceEnabled',
      type: IsarType.bool,
    )
  },
  estimateSize: _appSettingsEstimateSize,
  serialize: _appSettingsSerialize,
  deserialize: _appSettingsDeserialize,
  deserializeProp: _appSettingsDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _appSettingsGetId,
  getLinks: _appSettingsGetLinks,
  attach: _appSettingsAttach,
  version: '3.1.0+1',
);

int _appSettingsEstimateSize(
  AppSettings object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.language.length * 3;
  return bytesCount;
}

void _appSettingsSerialize(
  AppSettings object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.aceSpadesValue);
  writer.writeLong(offsets[1], object.aceValue);
  writer.writeLong(offsets[2], object.card2SpadesValue);
  writer.writeLong(offsets[3], object.card2Value);
  writer.writeLong(offsets[4], object.card8SpadesValue);
  writer.writeLong(offsets[5], object.card8Value);
  writer.writeBool(offsets[6], object.defaultBonusEnabled);
  writer.writeLong(offsets[7], object.defaultBonusValue);
  writer.writeLong(offsets[8], object.defaultConsecutiveWinsThreshold);
  writer.writeByte(offsets[9], object.defaultMode.index);
  writer.writeLong(offsets[10], object.defaultNewPlayerPenalty);
  writer.writeLong(offsets[11], object.defaultQuota);
  writer.writeBool(offsets[12], object.hapticsEnabled);
  writer.writeLong(offsets[13], object.jackSpadesValue);
  writer.writeLong(offsets[14], object.jackValue);
  writer.writeBool(offsets[15], object.jokerEnabled);
  writer.writeLong(offsets[16], object.jokerValue);
  writer.writeLong(offsets[17], object.kingSpadesValue);
  writer.writeLong(offsets[18], object.kingValue);
  writer.writeString(offsets[19], object.language);
  writer.writeLong(offsets[20], object.queenSpadesValue);
  writer.writeLong(offsets[21], object.queenValue);
  writer.writeBool(offsets[22], object.voiceEnabled);
}

AppSettings _appSettingsDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = AppSettings();
  object.aceSpadesValue = reader.readLong(offsets[0]);
  object.aceValue = reader.readLong(offsets[1]);
  object.card2SpadesValue = reader.readLong(offsets[2]);
  object.card2Value = reader.readLong(offsets[3]);
  object.card8SpadesValue = reader.readLong(offsets[4]);
  object.card8Value = reader.readLong(offsets[5]);
  object.defaultBonusEnabled = reader.readBool(offsets[6]);
  object.defaultBonusValue = reader.readLong(offsets[7]);
  object.defaultConsecutiveWinsThreshold = reader.readLong(offsets[8]);
  object.defaultMode =
      _AppSettingsdefaultModeValueEnumMap[reader.readByteOrNull(offsets[9])] ??
          GameMode.winCount;
  object.defaultNewPlayerPenalty = reader.readLong(offsets[10]);
  object.defaultQuota = reader.readLongOrNull(offsets[11]);
  object.hapticsEnabled = reader.readBool(offsets[12]);
  object.id = id;
  object.jackSpadesValue = reader.readLong(offsets[13]);
  object.jackValue = reader.readLong(offsets[14]);
  object.jokerEnabled = reader.readBool(offsets[15]);
  object.jokerValue = reader.readLong(offsets[16]);
  object.kingSpadesValue = reader.readLong(offsets[17]);
  object.kingValue = reader.readLong(offsets[18]);
  object.language = reader.readString(offsets[19]);
  object.queenSpadesValue = reader.readLong(offsets[20]);
  object.queenValue = reader.readLong(offsets[21]);
  object.voiceEnabled = reader.readBool(offsets[22]);
  return object;
}

P _appSettingsDeserializeProp<P>(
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
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readBool(offset)) as P;
    case 7:
      return (reader.readLong(offset)) as P;
    case 8:
      return (reader.readLong(offset)) as P;
    case 9:
      return (_AppSettingsdefaultModeValueEnumMap[
              reader.readByteOrNull(offset)] ??
          GameMode.winCount) as P;
    case 10:
      return (reader.readLong(offset)) as P;
    case 11:
      return (reader.readLongOrNull(offset)) as P;
    case 12:
      return (reader.readBool(offset)) as P;
    case 13:
      return (reader.readLong(offset)) as P;
    case 14:
      return (reader.readLong(offset)) as P;
    case 15:
      return (reader.readBool(offset)) as P;
    case 16:
      return (reader.readLong(offset)) as P;
    case 17:
      return (reader.readLong(offset)) as P;
    case 18:
      return (reader.readLong(offset)) as P;
    case 19:
      return (reader.readString(offset)) as P;
    case 20:
      return (reader.readLong(offset)) as P;
    case 21:
      return (reader.readLong(offset)) as P;
    case 22:
      return (reader.readBool(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _AppSettingsdefaultModeEnumValueMap = {
  'winCount': 0,
  'pointsCumul': 1,
};
const _AppSettingsdefaultModeValueEnumMap = {
  0: GameMode.winCount,
  1: GameMode.pointsCumul,
};

Id _appSettingsGetId(AppSettings object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _appSettingsGetLinks(AppSettings object) {
  return [];
}

void _appSettingsAttach(
    IsarCollection<dynamic> col, Id id, AppSettings object) {
  object.id = id;
}

extension AppSettingsQueryWhereSort
    on QueryBuilder<AppSettings, AppSettings, QWhere> {
  QueryBuilder<AppSettings, AppSettings, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension AppSettingsQueryWhere
    on QueryBuilder<AppSettings, AppSettings, QWhereClause> {
  QueryBuilder<AppSettings, AppSettings, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterWhereClause> idNotEqualTo(
      Id id) {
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

  QueryBuilder<AppSettings, AppSettings, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterWhereClause> idBetween(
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

extension AppSettingsQueryFilter
    on QueryBuilder<AppSettings, AppSettings, QFilterCondition> {
  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      aceSpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'aceSpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      aceSpadesValueBetween(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition> aceValueEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'aceValue',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      aceValueGreaterThan(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      aceValueLessThan(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition> aceValueBetween(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      card2SpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card2SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      card2ValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card2Value',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      card2ValueGreaterThan(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      card2ValueLessThan(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      card2ValueBetween(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      card8SpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card8SpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      card8ValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'card8Value',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      card8ValueGreaterThan(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      card8ValueLessThan(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      card8ValueBetween(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultBonusEnabledEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'defaultBonusEnabled',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultBonusValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'defaultBonusValue',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultBonusValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'defaultBonusValue',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultBonusValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'defaultBonusValue',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultBonusValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'defaultBonusValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultConsecutiveWinsThresholdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'defaultConsecutiveWinsThreshold',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultConsecutiveWinsThresholdGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'defaultConsecutiveWinsThreshold',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultConsecutiveWinsThresholdLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'defaultConsecutiveWinsThreshold',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultConsecutiveWinsThresholdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'defaultConsecutiveWinsThreshold',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultModeEqualTo(GameMode value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'defaultMode',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultModeGreaterThan(
    GameMode value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'defaultMode',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultModeLessThan(
    GameMode value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'defaultMode',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultModeBetween(
    GameMode lower,
    GameMode upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'defaultMode',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultNewPlayerPenaltyEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'defaultNewPlayerPenalty',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultNewPlayerPenaltyGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'defaultNewPlayerPenalty',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultNewPlayerPenaltyLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'defaultNewPlayerPenalty',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultNewPlayerPenaltyBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'defaultNewPlayerPenalty',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultQuotaIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'defaultQuota',
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultQuotaIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'defaultQuota',
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultQuotaEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'defaultQuota',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultQuotaGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'defaultQuota',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultQuotaLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'defaultQuota',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      defaultQuotaBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'defaultQuota',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      hapticsEnabledEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'hapticsEnabled',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition> idBetween(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      jackSpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'jackSpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      jackValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'jackValue',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      jackValueGreaterThan(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      jackValueLessThan(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      jackValueBetween(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      jokerEnabledEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'jokerEnabled',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      jokerValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'jokerValue',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      jokerValueGreaterThan(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      jokerValueLessThan(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      jokerValueBetween(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      kingSpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'kingSpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      kingValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'kingValue',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      kingValueGreaterThan(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      kingValueLessThan(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      kingValueBetween(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition> languageEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'language',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      languageGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'language',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      languageLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'language',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition> languageBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'language',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      languageStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'language',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      languageEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'language',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      languageContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'language',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition> languageMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'language',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      languageIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'language',
        value: '',
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      languageIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'language',
        value: '',
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      queenSpadesValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'queenSpadesValue',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      queenValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'queenValue',
        value: value,
      ));
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      queenValueGreaterThan(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      queenValueLessThan(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      queenValueBetween(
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

  QueryBuilder<AppSettings, AppSettings, QAfterFilterCondition>
      voiceEnabledEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'voiceEnabled',
        value: value,
      ));
    });
  }
}

extension AppSettingsQueryObject
    on QueryBuilder<AppSettings, AppSettings, QFilterCondition> {}

extension AppSettingsQueryLinks
    on QueryBuilder<AppSettings, AppSettings, QFilterCondition> {}

extension AppSettingsQuerySortBy
    on QueryBuilder<AppSettings, AppSettings, QSortBy> {
  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByAceSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'aceSpadesValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByAceSpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'aceSpadesValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByAceValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'aceValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByAceValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'aceValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByCard2SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card2SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByCard2SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card2SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByCard2Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card2Value', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByCard2ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card2Value', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByCard8SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card8SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByCard8SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card8SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByCard8Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card8Value', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByCard8ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card8Value', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByDefaultBonusEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultBonusEnabled', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByDefaultBonusEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultBonusEnabled', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByDefaultBonusValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultBonusValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByDefaultBonusValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultBonusValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByDefaultConsecutiveWinsThreshold() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultConsecutiveWinsThreshold', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByDefaultConsecutiveWinsThresholdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultConsecutiveWinsThreshold', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByDefaultMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultMode', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByDefaultModeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultMode', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByDefaultNewPlayerPenalty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultNewPlayerPenalty', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByDefaultNewPlayerPenaltyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultNewPlayerPenalty', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByDefaultQuota() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultQuota', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByDefaultQuotaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultQuota', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByHapticsEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hapticsEnabled', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByHapticsEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hapticsEnabled', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByJackSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jackSpadesValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByJackSpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jackSpadesValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByJackValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jackValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByJackValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jackValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByJokerEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jokerEnabled', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByJokerEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jokerEnabled', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByJokerValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jokerValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByJokerValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jokerValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByKingSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kingSpadesValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByKingSpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kingSpadesValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByKingValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kingValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByKingValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kingValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByLanguage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'language', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByLanguageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'language', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByQueenSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queenSpadesValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByQueenSpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queenSpadesValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByQueenValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queenValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByQueenValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queenValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> sortByVoiceEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'voiceEnabled', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      sortByVoiceEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'voiceEnabled', Sort.desc);
    });
  }
}

extension AppSettingsQuerySortThenBy
    on QueryBuilder<AppSettings, AppSettings, QSortThenBy> {
  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByAceSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'aceSpadesValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByAceSpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'aceSpadesValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByAceValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'aceValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByAceValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'aceValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByCard2SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card2SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByCard2SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card2SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByCard2Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card2Value', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByCard2ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card2Value', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByCard8SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card8SpadesValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByCard8SpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card8SpadesValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByCard8Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card8Value', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByCard8ValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'card8Value', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByDefaultBonusEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultBonusEnabled', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByDefaultBonusEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultBonusEnabled', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByDefaultBonusValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultBonusValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByDefaultBonusValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultBonusValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByDefaultConsecutiveWinsThreshold() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultConsecutiveWinsThreshold', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByDefaultConsecutiveWinsThresholdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultConsecutiveWinsThreshold', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByDefaultMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultMode', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByDefaultModeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultMode', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByDefaultNewPlayerPenalty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultNewPlayerPenalty', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByDefaultNewPlayerPenaltyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultNewPlayerPenalty', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByDefaultQuota() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultQuota', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByDefaultQuotaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultQuota', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByHapticsEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hapticsEnabled', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByHapticsEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hapticsEnabled', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByJackSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jackSpadesValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByJackSpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jackSpadesValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByJackValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jackValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByJackValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jackValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByJokerEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jokerEnabled', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByJokerEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jokerEnabled', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByJokerValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jokerValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByJokerValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'jokerValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByKingSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kingSpadesValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByKingSpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kingSpadesValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByKingValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kingValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByKingValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kingValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByLanguage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'language', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByLanguageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'language', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByQueenSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queenSpadesValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByQueenSpadesValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queenSpadesValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByQueenValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queenValue', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByQueenValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queenValue', Sort.desc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy> thenByVoiceEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'voiceEnabled', Sort.asc);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QAfterSortBy>
      thenByVoiceEnabledDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'voiceEnabled', Sort.desc);
    });
  }
}

extension AppSettingsQueryWhereDistinct
    on QueryBuilder<AppSettings, AppSettings, QDistinct> {
  QueryBuilder<AppSettings, AppSettings, QDistinct> distinctByAceSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'aceSpadesValue');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct> distinctByAceValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'aceValue');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct>
      distinctByCard2SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card2SpadesValue');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct> distinctByCard2Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card2Value');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct>
      distinctByCard8SpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card8SpadesValue');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct> distinctByCard8Value() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'card8Value');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct>
      distinctByDefaultBonusEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'defaultBonusEnabled');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct>
      distinctByDefaultBonusValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'defaultBonusValue');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct>
      distinctByDefaultConsecutiveWinsThreshold() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'defaultConsecutiveWinsThreshold');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct> distinctByDefaultMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'defaultMode');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct>
      distinctByDefaultNewPlayerPenalty() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'defaultNewPlayerPenalty');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct> distinctByDefaultQuota() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'defaultQuota');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct> distinctByHapticsEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'hapticsEnabled');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct>
      distinctByJackSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'jackSpadesValue');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct> distinctByJackValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'jackValue');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct> distinctByJokerEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'jokerEnabled');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct> distinctByJokerValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'jokerValue');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct>
      distinctByKingSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kingSpadesValue');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct> distinctByKingValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kingValue');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct> distinctByLanguage(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'language', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct>
      distinctByQueenSpadesValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'queenSpadesValue');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct> distinctByQueenValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'queenValue');
    });
  }

  QueryBuilder<AppSettings, AppSettings, QDistinct> distinctByVoiceEnabled() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'voiceEnabled');
    });
  }
}

extension AppSettingsQueryProperty
    on QueryBuilder<AppSettings, AppSettings, QQueryProperty> {
  QueryBuilder<AppSettings, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<AppSettings, int, QQueryOperations> aceSpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'aceSpadesValue');
    });
  }

  QueryBuilder<AppSettings, int, QQueryOperations> aceValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'aceValue');
    });
  }

  QueryBuilder<AppSettings, int, QQueryOperations> card2SpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card2SpadesValue');
    });
  }

  QueryBuilder<AppSettings, int, QQueryOperations> card2ValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card2Value');
    });
  }

  QueryBuilder<AppSettings, int, QQueryOperations> card8SpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card8SpadesValue');
    });
  }

  QueryBuilder<AppSettings, int, QQueryOperations> card8ValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'card8Value');
    });
  }

  QueryBuilder<AppSettings, bool, QQueryOperations>
      defaultBonusEnabledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'defaultBonusEnabled');
    });
  }

  QueryBuilder<AppSettings, int, QQueryOperations> defaultBonusValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'defaultBonusValue');
    });
  }

  QueryBuilder<AppSettings, int, QQueryOperations>
      defaultConsecutiveWinsThresholdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'defaultConsecutiveWinsThreshold');
    });
  }

  QueryBuilder<AppSettings, GameMode, QQueryOperations> defaultModeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'defaultMode');
    });
  }

  QueryBuilder<AppSettings, int, QQueryOperations>
      defaultNewPlayerPenaltyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'defaultNewPlayerPenalty');
    });
  }

  QueryBuilder<AppSettings, int?, QQueryOperations> defaultQuotaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'defaultQuota');
    });
  }

  QueryBuilder<AppSettings, bool, QQueryOperations> hapticsEnabledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'hapticsEnabled');
    });
  }

  QueryBuilder<AppSettings, int, QQueryOperations> jackSpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'jackSpadesValue');
    });
  }

  QueryBuilder<AppSettings, int, QQueryOperations> jackValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'jackValue');
    });
  }

  QueryBuilder<AppSettings, bool, QQueryOperations> jokerEnabledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'jokerEnabled');
    });
  }

  QueryBuilder<AppSettings, int, QQueryOperations> jokerValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'jokerValue');
    });
  }

  QueryBuilder<AppSettings, int, QQueryOperations> kingSpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kingSpadesValue');
    });
  }

  QueryBuilder<AppSettings, int, QQueryOperations> kingValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kingValue');
    });
  }

  QueryBuilder<AppSettings, String, QQueryOperations> languageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'language');
    });
  }

  QueryBuilder<AppSettings, int, QQueryOperations> queenSpadesValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'queenSpadesValue');
    });
  }

  QueryBuilder<AppSettings, int, QQueryOperations> queenValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'queenValue');
    });
  }

  QueryBuilder<AppSettings, bool, QQueryOperations> voiceEnabledProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'voiceEnabled');
    });
  }
}
