// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetAchievementCollection on Isar {
  IsarCollection<Achievement> get achievements => this.collection();
}

const AchievementSchema = CollectionSchema(
  name: r'Achievement',
  id: -1511299366265280024,
  properties: {
    r'achievedAt': PropertySchema(
      id: 0,
      name: r'achievedAt',
      type: IsarType.dateTime,
    ),
    r'bonusPoints': PropertySchema(
      id: 1,
      name: r'bonusPoints',
      type: IsarType.long,
    ),
    r'description': PropertySchema(
      id: 2,
      name: r'description',
      type: IsarType.string,
    ),
    r'isAchieved': PropertySchema(
      id: 3,
      name: r'isAchieved',
      type: IsarType.bool,
    ),
    r'requiredValue': PropertySchema(
      id: 4,
      name: r'requiredValue',
      type: IsarType.long,
    ),
    r'title': PropertySchema(
      id: 5,
      name: r'title',
      type: IsarType.string,
    ),
    r'triggerKey': PropertySchema(
      id: 6,
      name: r'triggerKey',
      type: IsarType.string,
    )
  },
  estimateSize: _achievementEstimateSize,
  serialize: _achievementSerialize,
  deserialize: _achievementDeserialize,
  deserializeProp: _achievementDeserializeProp,
  idName: r'id',
  indexes: {
    r'title_triggerKey': IndexSchema(
      id: 8307480831965917151,
      name: r'title_triggerKey',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'title',
          type: IndexType.hash,
          caseSensitive: true,
        ),
        IndexPropertySchema(
          name: r'triggerKey',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _achievementGetId,
  getLinks: _achievementGetLinks,
  attach: _achievementAttach,
  version: '3.1.0+1',
);

int _achievementEstimateSize(
  Achievement object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.description.length * 3;
  bytesCount += 3 + object.title.length * 3;
  bytesCount += 3 + object.triggerKey.length * 3;
  return bytesCount;
}

void _achievementSerialize(
  Achievement object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.achievedAt);
  writer.writeLong(offsets[1], object.bonusPoints);
  writer.writeString(offsets[2], object.description);
  writer.writeBool(offsets[3], object.isAchieved);
  writer.writeLong(offsets[4], object.requiredValue);
  writer.writeString(offsets[5], object.title);
  writer.writeString(offsets[6], object.triggerKey);
}

Achievement _achievementDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Achievement(
    achievedAt: reader.readDateTimeOrNull(offsets[0]),
    bonusPoints: reader.readLong(offsets[1]),
    description: reader.readString(offsets[2]),
    isAchieved: reader.readBoolOrNull(offsets[3]) ?? false,
    requiredValue: reader.readLong(offsets[4]),
    title: reader.readString(offsets[5]),
    triggerKey: reader.readString(offsets[6]),
  );
  object.id = id;
  return object;
}

P _achievementDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readBoolOrNull(offset) ?? false) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _achievementGetId(Achievement object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _achievementGetLinks(Achievement object) {
  return [];
}

void _achievementAttach(
    IsarCollection<dynamic> col, Id id, Achievement object) {
  object.id = id;
}

extension AchievementByIndex on IsarCollection<Achievement> {
  Future<Achievement?> getByTitleTriggerKey(String title, String triggerKey) {
    return getByIndex(r'title_triggerKey', [title, triggerKey]);
  }

  Achievement? getByTitleTriggerKeySync(String title, String triggerKey) {
    return getByIndexSync(r'title_triggerKey', [title, triggerKey]);
  }

  Future<bool> deleteByTitleTriggerKey(String title, String triggerKey) {
    return deleteByIndex(r'title_triggerKey', [title, triggerKey]);
  }

  bool deleteByTitleTriggerKeySync(String title, String triggerKey) {
    return deleteByIndexSync(r'title_triggerKey', [title, triggerKey]);
  }

  Future<List<Achievement?>> getAllByTitleTriggerKey(
      List<String> titleValues, List<String> triggerKeyValues) {
    final len = titleValues.length;
    assert(triggerKeyValues.length == len,
        'All index values must have the same length');
    final values = <List<dynamic>>[];
    for (var i = 0; i < len; i++) {
      values.add([titleValues[i], triggerKeyValues[i]]);
    }

    return getAllByIndex(r'title_triggerKey', values);
  }

  List<Achievement?> getAllByTitleTriggerKeySync(
      List<String> titleValues, List<String> triggerKeyValues) {
    final len = titleValues.length;
    assert(triggerKeyValues.length == len,
        'All index values must have the same length');
    final values = <List<dynamic>>[];
    for (var i = 0; i < len; i++) {
      values.add([titleValues[i], triggerKeyValues[i]]);
    }

    return getAllByIndexSync(r'title_triggerKey', values);
  }

  Future<int> deleteAllByTitleTriggerKey(
      List<String> titleValues, List<String> triggerKeyValues) {
    final len = titleValues.length;
    assert(triggerKeyValues.length == len,
        'All index values must have the same length');
    final values = <List<dynamic>>[];
    for (var i = 0; i < len; i++) {
      values.add([titleValues[i], triggerKeyValues[i]]);
    }

    return deleteAllByIndex(r'title_triggerKey', values);
  }

  int deleteAllByTitleTriggerKeySync(
      List<String> titleValues, List<String> triggerKeyValues) {
    final len = titleValues.length;
    assert(triggerKeyValues.length == len,
        'All index values must have the same length');
    final values = <List<dynamic>>[];
    for (var i = 0; i < len; i++) {
      values.add([titleValues[i], triggerKeyValues[i]]);
    }

    return deleteAllByIndexSync(r'title_triggerKey', values);
  }

  Future<Id> putByTitleTriggerKey(Achievement object) {
    return putByIndex(r'title_triggerKey', object);
  }

  Id putByTitleTriggerKeySync(Achievement object, {bool saveLinks = true}) {
    return putByIndexSync(r'title_triggerKey', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByTitleTriggerKey(List<Achievement> objects) {
    return putAllByIndex(r'title_triggerKey', objects);
  }

  List<Id> putAllByTitleTriggerKeySync(List<Achievement> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'title_triggerKey', objects,
        saveLinks: saveLinks);
  }
}

extension AchievementQueryWhereSort
    on QueryBuilder<Achievement, Achievement, QWhere> {
  QueryBuilder<Achievement, Achievement, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension AchievementQueryWhere
    on QueryBuilder<Achievement, Achievement, QWhereClause> {
  QueryBuilder<Achievement, Achievement, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<Achievement, Achievement, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterWhereClause> idBetween(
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

  QueryBuilder<Achievement, Achievement, QAfterWhereClause>
      titleEqualToAnyTriggerKey(String title) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'title_triggerKey',
        value: [title],
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterWhereClause>
      titleNotEqualToAnyTriggerKey(String title) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'title_triggerKey',
              lower: [],
              upper: [title],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'title_triggerKey',
              lower: [title],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'title_triggerKey',
              lower: [title],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'title_triggerKey',
              lower: [],
              upper: [title],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterWhereClause>
      titleTriggerKeyEqualTo(String title, String triggerKey) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'title_triggerKey',
        value: [title, triggerKey],
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterWhereClause>
      titleEqualToTriggerKeyNotEqualTo(String title, String triggerKey) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'title_triggerKey',
              lower: [title],
              upper: [title, triggerKey],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'title_triggerKey',
              lower: [title, triggerKey],
              includeLower: false,
              upper: [title],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'title_triggerKey',
              lower: [title, triggerKey],
              includeLower: false,
              upper: [title],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'title_triggerKey',
              lower: [title],
              upper: [title, triggerKey],
              includeUpper: false,
            ));
      }
    });
  }
}

extension AchievementQueryFilter
    on QueryBuilder<Achievement, Achievement, QFilterCondition> {
  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      achievedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'achievedAt',
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      achievedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'achievedAt',
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      achievedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'achievedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      achievedAtGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'achievedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      achievedAtLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'achievedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      achievedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'achievedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      bonusPointsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'bonusPoints',
        value: value,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      bonusPointsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'bonusPoints',
        value: value,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      bonusPointsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'bonusPoints',
        value: value,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      bonusPointsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'bonusPoints',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      descriptionEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      descriptionGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      descriptionLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      descriptionBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'description',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      descriptionStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      descriptionEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      descriptionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      descriptionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'description',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      descriptionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'description',
        value: '',
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      descriptionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'description',
        value: '',
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition> idBetween(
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

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      isAchievedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isAchieved',
        value: value,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      requiredValueEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'requiredValue',
        value: value,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      requiredValueGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'requiredValue',
        value: value,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      requiredValueLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'requiredValue',
        value: value,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      requiredValueBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'requiredValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition> titleEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      titleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition> titleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition> titleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'title',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition> titleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition> titleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition> titleContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition> titleMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'title',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition> titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      triggerKeyEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'triggerKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      triggerKeyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'triggerKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      triggerKeyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'triggerKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      triggerKeyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'triggerKey',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      triggerKeyStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'triggerKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      triggerKeyEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'triggerKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      triggerKeyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'triggerKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      triggerKeyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'triggerKey',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      triggerKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'triggerKey',
        value: '',
      ));
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterFilterCondition>
      triggerKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'triggerKey',
        value: '',
      ));
    });
  }
}

extension AchievementQueryObject
    on QueryBuilder<Achievement, Achievement, QFilterCondition> {}

extension AchievementQueryLinks
    on QueryBuilder<Achievement, Achievement, QFilterCondition> {}

extension AchievementQuerySortBy
    on QueryBuilder<Achievement, Achievement, QSortBy> {
  QueryBuilder<Achievement, Achievement, QAfterSortBy> sortByAchievedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'achievedAt', Sort.asc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> sortByAchievedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'achievedAt', Sort.desc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> sortByBonusPoints() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bonusPoints', Sort.asc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> sortByBonusPointsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bonusPoints', Sort.desc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> sortByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> sortByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> sortByIsAchieved() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAchieved', Sort.asc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> sortByIsAchievedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAchieved', Sort.desc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> sortByRequiredValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requiredValue', Sort.asc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy>
      sortByRequiredValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requiredValue', Sort.desc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> sortByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> sortByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> sortByTriggerKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'triggerKey', Sort.asc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> sortByTriggerKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'triggerKey', Sort.desc);
    });
  }
}

extension AchievementQuerySortThenBy
    on QueryBuilder<Achievement, Achievement, QSortThenBy> {
  QueryBuilder<Achievement, Achievement, QAfterSortBy> thenByAchievedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'achievedAt', Sort.asc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> thenByAchievedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'achievedAt', Sort.desc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> thenByBonusPoints() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bonusPoints', Sort.asc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> thenByBonusPointsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bonusPoints', Sort.desc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> thenByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> thenByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> thenByIsAchieved() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAchieved', Sort.asc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> thenByIsAchievedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAchieved', Sort.desc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> thenByRequiredValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requiredValue', Sort.asc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy>
      thenByRequiredValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requiredValue', Sort.desc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> thenByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> thenByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> thenByTriggerKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'triggerKey', Sort.asc);
    });
  }

  QueryBuilder<Achievement, Achievement, QAfterSortBy> thenByTriggerKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'triggerKey', Sort.desc);
    });
  }
}

extension AchievementQueryWhereDistinct
    on QueryBuilder<Achievement, Achievement, QDistinct> {
  QueryBuilder<Achievement, Achievement, QDistinct> distinctByAchievedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'achievedAt');
    });
  }

  QueryBuilder<Achievement, Achievement, QDistinct> distinctByBonusPoints() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'bonusPoints');
    });
  }

  QueryBuilder<Achievement, Achievement, QDistinct> distinctByDescription(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'description', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Achievement, Achievement, QDistinct> distinctByIsAchieved() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isAchieved');
    });
  }

  QueryBuilder<Achievement, Achievement, QDistinct> distinctByRequiredValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'requiredValue');
    });
  }

  QueryBuilder<Achievement, Achievement, QDistinct> distinctByTitle(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'title', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Achievement, Achievement, QDistinct> distinctByTriggerKey(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'triggerKey', caseSensitive: caseSensitive);
    });
  }
}

extension AchievementQueryProperty
    on QueryBuilder<Achievement, Achievement, QQueryProperty> {
  QueryBuilder<Achievement, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Achievement, DateTime?, QQueryOperations> achievedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'achievedAt');
    });
  }

  QueryBuilder<Achievement, int, QQueryOperations> bonusPointsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bonusPoints');
    });
  }

  QueryBuilder<Achievement, String, QQueryOperations> descriptionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'description');
    });
  }

  QueryBuilder<Achievement, bool, QQueryOperations> isAchievedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isAchieved');
    });
  }

  QueryBuilder<Achievement, int, QQueryOperations> requiredValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'requiredValue');
    });
  }

  QueryBuilder<Achievement, String, QQueryOperations> titleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'title');
    });
  }

  QueryBuilder<Achievement, String, QQueryOperations> triggerKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'triggerKey');
    });
  }
}
