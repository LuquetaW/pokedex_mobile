// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drift_poke_database.dart';

// ignore_for_file: type=lint
class $FavoritePokemonTableTable extends FavoritePokemonTable
    with TableInfo<$FavoritePokemonTableTable, FavoritePokemonTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoritePokemonTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _pokemonIdMeta =
      const VerificationMeta('pokemonId');
  @override
  late final GeneratedColumn<int> pokemonId = GeneratedColumn<int>(
      'pokemon_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _spriteUrlMeta =
      const VerificationMeta('spriteUrl');
  @override
  late final GeneratedColumn<String> spriteUrl = GeneratedColumn<String>(
      'sprite_url', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typesMeta = const VerificationMeta('types');
  @override
  late final GeneratedColumn<String> types = GeneratedColumn<String>(
      'types', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _weightMeta = const VerificationMeta('weight');
  @override
  late final GeneratedColumn<double> weight = GeneratedColumn<double>(
      'weight', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<double> height = GeneratedColumn<double>(
      'height', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _savedAtMeta =
      const VerificationMeta('savedAt');
  @override
  late final GeneratedColumn<DateTime> savedAt = GeneratedColumn<DateTime>(
      'saved_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, pokemonId, name, spriteUrl, types, weight, height, savedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorite_pokemon_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<FavoritePokemonTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('pokemon_id')) {
      context.handle(_pokemonIdMeta,
          pokemonId.isAcceptableOrUnknown(data['pokemon_id']!, _pokemonIdMeta));
    } else if (isInserting) {
      context.missing(_pokemonIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sprite_url')) {
      context.handle(_spriteUrlMeta,
          spriteUrl.isAcceptableOrUnknown(data['sprite_url']!, _spriteUrlMeta));
    } else if (isInserting) {
      context.missing(_spriteUrlMeta);
    }
    if (data.containsKey('types')) {
      context.handle(
          _typesMeta, types.isAcceptableOrUnknown(data['types']!, _typesMeta));
    } else if (isInserting) {
      context.missing(_typesMeta);
    }
    if (data.containsKey('weight')) {
      context.handle(_weightMeta,
          weight.isAcceptableOrUnknown(data['weight']!, _weightMeta));
    } else if (isInserting) {
      context.missing(_weightMeta);
    }
    if (data.containsKey('height')) {
      context.handle(_heightMeta,
          height.isAcceptableOrUnknown(data['height']!, _heightMeta));
    } else if (isInserting) {
      context.missing(_heightMeta);
    }
    if (data.containsKey('saved_at')) {
      context.handle(_savedAtMeta,
          savedAt.isAcceptableOrUnknown(data['saved_at']!, _savedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FavoritePokemonTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoritePokemonTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      pokemonId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}pokemon_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      spriteUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sprite_url'])!,
      types: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}types'])!,
      weight: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}weight'])!,
      height: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}height'])!,
      savedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}saved_at'])!,
    );
  }

  @override
  $FavoritePokemonTableTable createAlias(String alias) {
    return $FavoritePokemonTableTable(attachedDatabase, alias);
  }
}

class FavoritePokemonTableData extends DataClass
    implements Insertable<FavoritePokemonTableData> {
  final int id;
  final int pokemonId;
  final String name;
  final String spriteUrl;
  final String types;
  final double weight;
  final double height;
  final DateTime savedAt;
  const FavoritePokemonTableData(
      {required this.id,
      required this.pokemonId,
      required this.name,
      required this.spriteUrl,
      required this.types,
      required this.weight,
      required this.height,
      required this.savedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['pokemon_id'] = Variable<int>(pokemonId);
    map['name'] = Variable<String>(name);
    map['sprite_url'] = Variable<String>(spriteUrl);
    map['types'] = Variable<String>(types);
    map['weight'] = Variable<double>(weight);
    map['height'] = Variable<double>(height);
    map['saved_at'] = Variable<DateTime>(savedAt);
    return map;
  }

  FavoritePokemonTableCompanion toCompanion(bool nullToAbsent) {
    return FavoritePokemonTableCompanion(
      id: Value(id),
      pokemonId: Value(pokemonId),
      name: Value(name),
      spriteUrl: Value(spriteUrl),
      types: Value(types),
      weight: Value(weight),
      height: Value(height),
      savedAt: Value(savedAt),
    );
  }

  factory FavoritePokemonTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoritePokemonTableData(
      id: serializer.fromJson<int>(json['id']),
      pokemonId: serializer.fromJson<int>(json['pokemonId']),
      name: serializer.fromJson<String>(json['name']),
      spriteUrl: serializer.fromJson<String>(json['spriteUrl']),
      types: serializer.fromJson<String>(json['types']),
      weight: serializer.fromJson<double>(json['weight']),
      height: serializer.fromJson<double>(json['height']),
      savedAt: serializer.fromJson<DateTime>(json['savedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'pokemonId': serializer.toJson<int>(pokemonId),
      'name': serializer.toJson<String>(name),
      'spriteUrl': serializer.toJson<String>(spriteUrl),
      'types': serializer.toJson<String>(types),
      'weight': serializer.toJson<double>(weight),
      'height': serializer.toJson<double>(height),
      'savedAt': serializer.toJson<DateTime>(savedAt),
    };
  }

  FavoritePokemonTableData copyWith(
          {int? id,
          int? pokemonId,
          String? name,
          String? spriteUrl,
          String? types,
          double? weight,
          double? height,
          DateTime? savedAt}) =>
      FavoritePokemonTableData(
        id: id ?? this.id,
        pokemonId: pokemonId ?? this.pokemonId,
        name: name ?? this.name,
        spriteUrl: spriteUrl ?? this.spriteUrl,
        types: types ?? this.types,
        weight: weight ?? this.weight,
        height: height ?? this.height,
        savedAt: savedAt ?? this.savedAt,
      );
  FavoritePokemonTableData copyWithCompanion(
      FavoritePokemonTableCompanion data) {
    return FavoritePokemonTableData(
      id: data.id.present ? data.id.value : this.id,
      pokemonId: data.pokemonId.present ? data.pokemonId.value : this.pokemonId,
      name: data.name.present ? data.name.value : this.name,
      spriteUrl: data.spriteUrl.present ? data.spriteUrl.value : this.spriteUrl,
      types: data.types.present ? data.types.value : this.types,
      weight: data.weight.present ? data.weight.value : this.weight,
      height: data.height.present ? data.height.value : this.height,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoritePokemonTableData(')
          ..write('id: $id, ')
          ..write('pokemonId: $pokemonId, ')
          ..write('name: $name, ')
          ..write('spriteUrl: $spriteUrl, ')
          ..write('types: $types, ')
          ..write('weight: $weight, ')
          ..write('height: $height, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, pokemonId, name, spriteUrl, types, weight, height, savedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoritePokemonTableData &&
          other.id == this.id &&
          other.pokemonId == this.pokemonId &&
          other.name == this.name &&
          other.spriteUrl == this.spriteUrl &&
          other.types == this.types &&
          other.weight == this.weight &&
          other.height == this.height &&
          other.savedAt == this.savedAt);
}

class FavoritePokemonTableCompanion
    extends UpdateCompanion<FavoritePokemonTableData> {
  final Value<int> id;
  final Value<int> pokemonId;
  final Value<String> name;
  final Value<String> spriteUrl;
  final Value<String> types;
  final Value<double> weight;
  final Value<double> height;
  final Value<DateTime> savedAt;
  const FavoritePokemonTableCompanion({
    this.id = const Value.absent(),
    this.pokemonId = const Value.absent(),
    this.name = const Value.absent(),
    this.spriteUrl = const Value.absent(),
    this.types = const Value.absent(),
    this.weight = const Value.absent(),
    this.height = const Value.absent(),
    this.savedAt = const Value.absent(),
  });
  FavoritePokemonTableCompanion.insert({
    this.id = const Value.absent(),
    required int pokemonId,
    required String name,
    required String spriteUrl,
    required String types,
    required double weight,
    required double height,
    this.savedAt = const Value.absent(),
  })  : pokemonId = Value(pokemonId),
        name = Value(name),
        spriteUrl = Value(spriteUrl),
        types = Value(types),
        weight = Value(weight),
        height = Value(height);
  static Insertable<FavoritePokemonTableData> custom({
    Expression<int>? id,
    Expression<int>? pokemonId,
    Expression<String>? name,
    Expression<String>? spriteUrl,
    Expression<String>? types,
    Expression<double>? weight,
    Expression<double>? height,
    Expression<DateTime>? savedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (pokemonId != null) 'pokemon_id': pokemonId,
      if (name != null) 'name': name,
      if (spriteUrl != null) 'sprite_url': spriteUrl,
      if (types != null) 'types': types,
      if (weight != null) 'weight': weight,
      if (height != null) 'height': height,
      if (savedAt != null) 'saved_at': savedAt,
    });
  }

  FavoritePokemonTableCompanion copyWith(
      {Value<int>? id,
      Value<int>? pokemonId,
      Value<String>? name,
      Value<String>? spriteUrl,
      Value<String>? types,
      Value<double>? weight,
      Value<double>? height,
      Value<DateTime>? savedAt}) {
    return FavoritePokemonTableCompanion(
      id: id ?? this.id,
      pokemonId: pokemonId ?? this.pokemonId,
      name: name ?? this.name,
      spriteUrl: spriteUrl ?? this.spriteUrl,
      types: types ?? this.types,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      savedAt: savedAt ?? this.savedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (pokemonId.present) {
      map['pokemon_id'] = Variable<int>(pokemonId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (spriteUrl.present) {
      map['sprite_url'] = Variable<String>(spriteUrl.value);
    }
    if (types.present) {
      map['types'] = Variable<String>(types.value);
    }
    if (weight.present) {
      map['weight'] = Variable<double>(weight.value);
    }
    if (height.present) {
      map['height'] = Variable<double>(height.value);
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<DateTime>(savedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoritePokemonTableCompanion(')
          ..write('id: $id, ')
          ..write('pokemonId: $pokemonId, ')
          ..write('name: $name, ')
          ..write('spriteUrl: $spriteUrl, ')
          ..write('types: $types, ')
          ..write('weight: $weight, ')
          ..write('height: $height, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$DriftPokeDatabase extends GeneratedDatabase {
  _$DriftPokeDatabase(QueryExecutor e) : super(e);
  $DriftPokeDatabaseManager get managers => $DriftPokeDatabaseManager(this);
  late final $FavoritePokemonTableTable favoritePokemonTable =
      $FavoritePokemonTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [favoritePokemonTable];
}

typedef $$FavoritePokemonTableTableCreateCompanionBuilder
    = FavoritePokemonTableCompanion Function({
  Value<int> id,
  required int pokemonId,
  required String name,
  required String spriteUrl,
  required String types,
  required double weight,
  required double height,
  Value<DateTime> savedAt,
});
typedef $$FavoritePokemonTableTableUpdateCompanionBuilder
    = FavoritePokemonTableCompanion Function({
  Value<int> id,
  Value<int> pokemonId,
  Value<String> name,
  Value<String> spriteUrl,
  Value<String> types,
  Value<double> weight,
  Value<double> height,
  Value<DateTime> savedAt,
});

class $$FavoritePokemonTableTableFilterComposer
    extends Composer<_$DriftPokeDatabase, $FavoritePokemonTableTable> {
  $$FavoritePokemonTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get pokemonId => $composableBuilder(
      column: $table.pokemonId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get spriteUrl => $composableBuilder(
      column: $table.spriteUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get types => $composableBuilder(
      column: $table.types, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get weight => $composableBuilder(
      column: $table.weight, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get height => $composableBuilder(
      column: $table.height, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get savedAt => $composableBuilder(
      column: $table.savedAt, builder: (column) => ColumnFilters(column));
}

class $$FavoritePokemonTableTableOrderingComposer
    extends Composer<_$DriftPokeDatabase, $FavoritePokemonTableTable> {
  $$FavoritePokemonTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get pokemonId => $composableBuilder(
      column: $table.pokemonId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get spriteUrl => $composableBuilder(
      column: $table.spriteUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get types => $composableBuilder(
      column: $table.types, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get weight => $composableBuilder(
      column: $table.weight, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get height => $composableBuilder(
      column: $table.height, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get savedAt => $composableBuilder(
      column: $table.savedAt, builder: (column) => ColumnOrderings(column));
}

class $$FavoritePokemonTableTableAnnotationComposer
    extends Composer<_$DriftPokeDatabase, $FavoritePokemonTableTable> {
  $$FavoritePokemonTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get pokemonId =>
      $composableBuilder(column: $table.pokemonId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get spriteUrl =>
      $composableBuilder(column: $table.spriteUrl, builder: (column) => column);

  GeneratedColumn<String> get types =>
      $composableBuilder(column: $table.types, builder: (column) => column);

  GeneratedColumn<double> get weight =>
      $composableBuilder(column: $table.weight, builder: (column) => column);

  GeneratedColumn<double> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<DateTime> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);
}

class $$FavoritePokemonTableTableTableManager extends RootTableManager<
    _$DriftPokeDatabase,
    $FavoritePokemonTableTable,
    FavoritePokemonTableData,
    $$FavoritePokemonTableTableFilterComposer,
    $$FavoritePokemonTableTableOrderingComposer,
    $$FavoritePokemonTableTableAnnotationComposer,
    $$FavoritePokemonTableTableCreateCompanionBuilder,
    $$FavoritePokemonTableTableUpdateCompanionBuilder,
    (
      FavoritePokemonTableData,
      BaseReferences<_$DriftPokeDatabase, $FavoritePokemonTableTable,
          FavoritePokemonTableData>
    ),
    FavoritePokemonTableData,
    PrefetchHooks Function()> {
  $$FavoritePokemonTableTableTableManager(
      _$DriftPokeDatabase db, $FavoritePokemonTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoritePokemonTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoritePokemonTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoritePokemonTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> pokemonId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> spriteUrl = const Value.absent(),
            Value<String> types = const Value.absent(),
            Value<double> weight = const Value.absent(),
            Value<double> height = const Value.absent(),
            Value<DateTime> savedAt = const Value.absent(),
          }) =>
              FavoritePokemonTableCompanion(
            id: id,
            pokemonId: pokemonId,
            name: name,
            spriteUrl: spriteUrl,
            types: types,
            weight: weight,
            height: height,
            savedAt: savedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int pokemonId,
            required String name,
            required String spriteUrl,
            required String types,
            required double weight,
            required double height,
            Value<DateTime> savedAt = const Value.absent(),
          }) =>
              FavoritePokemonTableCompanion.insert(
            id: id,
            pokemonId: pokemonId,
            name: name,
            spriteUrl: spriteUrl,
            types: types,
            weight: weight,
            height: height,
            savedAt: savedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FavoritePokemonTableTableProcessedTableManager
    = ProcessedTableManager<
        _$DriftPokeDatabase,
        $FavoritePokemonTableTable,
        FavoritePokemonTableData,
        $$FavoritePokemonTableTableFilterComposer,
        $$FavoritePokemonTableTableOrderingComposer,
        $$FavoritePokemonTableTableAnnotationComposer,
        $$FavoritePokemonTableTableCreateCompanionBuilder,
        $$FavoritePokemonTableTableUpdateCompanionBuilder,
        (
          FavoritePokemonTableData,
          BaseReferences<_$DriftPokeDatabase, $FavoritePokemonTableTable,
              FavoritePokemonTableData>
        ),
        FavoritePokemonTableData,
        PrefetchHooks Function()>;

class $DriftPokeDatabaseManager {
  final _$DriftPokeDatabase _db;
  $DriftPokeDatabaseManager(this._db);
  $$FavoritePokemonTableTableTableManager get favoritePokemonTable =>
      $$FavoritePokemonTableTableTableManager(_db, _db.favoritePokemonTable);
}
