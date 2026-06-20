// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PokemonDetail _$PokemonDetailFromJson(Map<String, dynamic> json) {
  return _PokemonDetail.fromJson(json);
}

/// @nodoc
mixin _$PokemonDetail {
  @JsonKey(name: 'id')
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'name')
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'base_experience')
  int? get baseExperience => throw _privateConstructorUsedError;
  @JsonKey(name: 'height')
  int get height => throw _privateConstructorUsedError;
  @JsonKey(name: 'weight')
  int get weight => throw _privateConstructorUsedError;
  @JsonKey(name: 'order')
  int get order => throw _privateConstructorUsedError;
  @JsonKey(name: 'types')
  List<PokemonTypeSlot> get types => throw _privateConstructorUsedError;
  @JsonKey(name: 'stats')
  List<PokemonStat> get stats => throw _privateConstructorUsedError;
  @JsonKey(name: 'abilities')
  List<PokemonAbilitySlot> get abilities => throw _privateConstructorUsedError;
  @JsonKey(name: 'sprites')
  PokemonSprites get sprites => throw _privateConstructorUsedError;
  @JsonKey(name: 'moves')
  List<PokemonMoveSlot> get moves => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PokemonDetailCopyWith<PokemonDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonDetailCopyWith<$Res> {
  factory $PokemonDetailCopyWith(
          PokemonDetail value, $Res Function(PokemonDetail) then) =
      _$PokemonDetailCopyWithImpl<$Res, PokemonDetail>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int id,
      @JsonKey(name: 'name') String name,
      @JsonKey(name: 'base_experience') int? baseExperience,
      @JsonKey(name: 'height') int height,
      @JsonKey(name: 'weight') int weight,
      @JsonKey(name: 'order') int order,
      @JsonKey(name: 'types') List<PokemonTypeSlot> types,
      @JsonKey(name: 'stats') List<PokemonStat> stats,
      @JsonKey(name: 'abilities') List<PokemonAbilitySlot> abilities,
      @JsonKey(name: 'sprites') PokemonSprites sprites,
      @JsonKey(name: 'moves') List<PokemonMoveSlot> moves});

  $PokemonSpritesCopyWith<$Res> get sprites;
}

/// @nodoc
class _$PokemonDetailCopyWithImpl<$Res, $Val extends PokemonDetail>
    implements $PokemonDetailCopyWith<$Res> {
  _$PokemonDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? baseExperience = freezed,
    Object? height = null,
    Object? weight = null,
    Object? order = null,
    Object? types = null,
    Object? stats = null,
    Object? abilities = null,
    Object? sprites = null,
    Object? moves = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      baseExperience: freezed == baseExperience
          ? _value.baseExperience
          : baseExperience // ignore: cast_nullable_to_non_nullable
              as int?,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as int,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      types: null == types
          ? _value.types
          : types // ignore: cast_nullable_to_non_nullable
              as List<PokemonTypeSlot>,
      stats: null == stats
          ? _value.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as List<PokemonStat>,
      abilities: null == abilities
          ? _value.abilities
          : abilities // ignore: cast_nullable_to_non_nullable
              as List<PokemonAbilitySlot>,
      sprites: null == sprites
          ? _value.sprites
          : sprites // ignore: cast_nullable_to_non_nullable
              as PokemonSprites,
      moves: null == moves
          ? _value.moves
          : moves // ignore: cast_nullable_to_non_nullable
              as List<PokemonMoveSlot>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PokemonSpritesCopyWith<$Res> get sprites {
    return $PokemonSpritesCopyWith<$Res>(_value.sprites, (value) {
      return _then(_value.copyWith(sprites: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonDetailImplCopyWith<$Res>
    implements $PokemonDetailCopyWith<$Res> {
  factory _$$PokemonDetailImplCopyWith(
          _$PokemonDetailImpl value, $Res Function(_$PokemonDetailImpl) then) =
      __$$PokemonDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int id,
      @JsonKey(name: 'name') String name,
      @JsonKey(name: 'base_experience') int? baseExperience,
      @JsonKey(name: 'height') int height,
      @JsonKey(name: 'weight') int weight,
      @JsonKey(name: 'order') int order,
      @JsonKey(name: 'types') List<PokemonTypeSlot> types,
      @JsonKey(name: 'stats') List<PokemonStat> stats,
      @JsonKey(name: 'abilities') List<PokemonAbilitySlot> abilities,
      @JsonKey(name: 'sprites') PokemonSprites sprites,
      @JsonKey(name: 'moves') List<PokemonMoveSlot> moves});

  @override
  $PokemonSpritesCopyWith<$Res> get sprites;
}

/// @nodoc
class __$$PokemonDetailImplCopyWithImpl<$Res>
    extends _$PokemonDetailCopyWithImpl<$Res, _$PokemonDetailImpl>
    implements _$$PokemonDetailImplCopyWith<$Res> {
  __$$PokemonDetailImplCopyWithImpl(
      _$PokemonDetailImpl _value, $Res Function(_$PokemonDetailImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? baseExperience = freezed,
    Object? height = null,
    Object? weight = null,
    Object? order = null,
    Object? types = null,
    Object? stats = null,
    Object? abilities = null,
    Object? sprites = null,
    Object? moves = null,
  }) {
    return _then(_$PokemonDetailImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      baseExperience: freezed == baseExperience
          ? _value.baseExperience
          : baseExperience // ignore: cast_nullable_to_non_nullable
              as int?,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as int,
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as int,
      types: null == types
          ? _value._types
          : types // ignore: cast_nullable_to_non_nullable
              as List<PokemonTypeSlot>,
      stats: null == stats
          ? _value._stats
          : stats // ignore: cast_nullable_to_non_nullable
              as List<PokemonStat>,
      abilities: null == abilities
          ? _value._abilities
          : abilities // ignore: cast_nullable_to_non_nullable
              as List<PokemonAbilitySlot>,
      sprites: null == sprites
          ? _value.sprites
          : sprites // ignore: cast_nullable_to_non_nullable
              as PokemonSprites,
      moves: null == moves
          ? _value._moves
          : moves // ignore: cast_nullable_to_non_nullable
              as List<PokemonMoveSlot>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonDetailImpl implements _PokemonDetail {
  const _$PokemonDetailImpl(
      {@JsonKey(name: 'id') required this.id,
      @JsonKey(name: 'name') required this.name,
      @JsonKey(name: 'base_experience') this.baseExperience,
      @JsonKey(name: 'height') required this.height,
      @JsonKey(name: 'weight') required this.weight,
      @JsonKey(name: 'order') required this.order,
      @JsonKey(name: 'types') required final List<PokemonTypeSlot> types,
      @JsonKey(name: 'stats') required final List<PokemonStat> stats,
      @JsonKey(name: 'abilities')
      required final List<PokemonAbilitySlot> abilities,
      @JsonKey(name: 'sprites') required this.sprites,
      @JsonKey(name: 'moves') required final List<PokemonMoveSlot> moves})
      : _types = types,
        _stats = stats,
        _abilities = abilities,
        _moves = moves;

  factory _$PokemonDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonDetailImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int id;
  @override
  @JsonKey(name: 'name')
  final String name;
  @override
  @JsonKey(name: 'base_experience')
  final int? baseExperience;
  @override
  @JsonKey(name: 'height')
  final int height;
  @override
  @JsonKey(name: 'weight')
  final int weight;
  @override
  @JsonKey(name: 'order')
  final int order;
  final List<PokemonTypeSlot> _types;
  @override
  @JsonKey(name: 'types')
  List<PokemonTypeSlot> get types {
    if (_types is EqualUnmodifiableListView) return _types;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_types);
  }

  final List<PokemonStat> _stats;
  @override
  @JsonKey(name: 'stats')
  List<PokemonStat> get stats {
    if (_stats is EqualUnmodifiableListView) return _stats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stats);
  }

  final List<PokemonAbilitySlot> _abilities;
  @override
  @JsonKey(name: 'abilities')
  List<PokemonAbilitySlot> get abilities {
    if (_abilities is EqualUnmodifiableListView) return _abilities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_abilities);
  }

  @override
  @JsonKey(name: 'sprites')
  final PokemonSprites sprites;
  final List<PokemonMoveSlot> _moves;
  @override
  @JsonKey(name: 'moves')
  List<PokemonMoveSlot> get moves {
    if (_moves is EqualUnmodifiableListView) return _moves;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_moves);
  }

  @override
  String toString() {
    return 'PokemonDetail(id: $id, name: $name, baseExperience: $baseExperience, height: $height, weight: $weight, order: $order, types: $types, stats: $stats, abilities: $abilities, sprites: $sprites, moves: $moves)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonDetailImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.baseExperience, baseExperience) ||
                other.baseExperience == baseExperience) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.order, order) || other.order == order) &&
            const DeepCollectionEquality().equals(other._types, _types) &&
            const DeepCollectionEquality().equals(other._stats, _stats) &&
            const DeepCollectionEquality()
                .equals(other._abilities, _abilities) &&
            (identical(other.sprites, sprites) || other.sprites == sprites) &&
            const DeepCollectionEquality().equals(other._moves, _moves));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      baseExperience,
      height,
      weight,
      order,
      const DeepCollectionEquality().hash(_types),
      const DeepCollectionEquality().hash(_stats),
      const DeepCollectionEquality().hash(_abilities),
      sprites,
      const DeepCollectionEquality().hash(_moves));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonDetailImplCopyWith<_$PokemonDetailImpl> get copyWith =>
      __$$PokemonDetailImplCopyWithImpl<_$PokemonDetailImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonDetailImplToJson(
      this,
    );
  }
}

abstract class _PokemonDetail implements PokemonDetail {
  const factory _PokemonDetail(
          {@JsonKey(name: 'id') required final int id,
          @JsonKey(name: 'name') required final String name,
          @JsonKey(name: 'base_experience') final int? baseExperience,
          @JsonKey(name: 'height') required final int height,
          @JsonKey(name: 'weight') required final int weight,
          @JsonKey(name: 'order') required final int order,
          @JsonKey(name: 'types') required final List<PokemonTypeSlot> types,
          @JsonKey(name: 'stats') required final List<PokemonStat> stats,
          @JsonKey(name: 'abilities')
          required final List<PokemonAbilitySlot> abilities,
          @JsonKey(name: 'sprites') required final PokemonSprites sprites,
          @JsonKey(name: 'moves') required final List<PokemonMoveSlot> moves}) =
      _$PokemonDetailImpl;

  factory _PokemonDetail.fromJson(Map<String, dynamic> json) =
      _$PokemonDetailImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  int get id;
  @override
  @JsonKey(name: 'name')
  String get name;
  @override
  @JsonKey(name: 'base_experience')
  int? get baseExperience;
  @override
  @JsonKey(name: 'height')
  int get height;
  @override
  @JsonKey(name: 'weight')
  int get weight;
  @override
  @JsonKey(name: 'order')
  int get order;
  @override
  @JsonKey(name: 'types')
  List<PokemonTypeSlot> get types;
  @override
  @JsonKey(name: 'stats')
  List<PokemonStat> get stats;
  @override
  @JsonKey(name: 'abilities')
  List<PokemonAbilitySlot> get abilities;
  @override
  @JsonKey(name: 'sprites')
  PokemonSprites get sprites;
  @override
  @JsonKey(name: 'moves')
  List<PokemonMoveSlot> get moves;
  @override
  @JsonKey(ignore: true)
  _$$PokemonDetailImplCopyWith<_$PokemonDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonTypeSlot _$PokemonTypeSlotFromJson(Map<String, dynamic> json) {
  return _PokemonTypeSlot.fromJson(json);
}

/// @nodoc
mixin _$PokemonTypeSlot {
  @JsonKey(name: 'slot')
  int get slot => throw _privateConstructorUsedError;
  @JsonKey(name: 'type')
  NamedResource get type => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PokemonTypeSlotCopyWith<PokemonTypeSlot> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonTypeSlotCopyWith<$Res> {
  factory $PokemonTypeSlotCopyWith(
          PokemonTypeSlot value, $Res Function(PokemonTypeSlot) then) =
      _$PokemonTypeSlotCopyWithImpl<$Res, PokemonTypeSlot>;
  @useResult
  $Res call(
      {@JsonKey(name: 'slot') int slot,
      @JsonKey(name: 'type') NamedResource type});

  $NamedResourceCopyWith<$Res> get type;
}

/// @nodoc
class _$PokemonTypeSlotCopyWithImpl<$Res, $Val extends PokemonTypeSlot>
    implements $PokemonTypeSlotCopyWith<$Res> {
  _$PokemonTypeSlotCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? slot = null,
    Object? type = null,
  }) {
    return _then(_value.copyWith(
      slot: null == slot
          ? _value.slot
          : slot // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as NamedResource,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $NamedResourceCopyWith<$Res> get type {
    return $NamedResourceCopyWith<$Res>(_value.type, (value) {
      return _then(_value.copyWith(type: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonTypeSlotImplCopyWith<$Res>
    implements $PokemonTypeSlotCopyWith<$Res> {
  factory _$$PokemonTypeSlotImplCopyWith(_$PokemonTypeSlotImpl value,
          $Res Function(_$PokemonTypeSlotImpl) then) =
      __$$PokemonTypeSlotImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'slot') int slot,
      @JsonKey(name: 'type') NamedResource type});

  @override
  $NamedResourceCopyWith<$Res> get type;
}

/// @nodoc
class __$$PokemonTypeSlotImplCopyWithImpl<$Res>
    extends _$PokemonTypeSlotCopyWithImpl<$Res, _$PokemonTypeSlotImpl>
    implements _$$PokemonTypeSlotImplCopyWith<$Res> {
  __$$PokemonTypeSlotImplCopyWithImpl(
      _$PokemonTypeSlotImpl _value, $Res Function(_$PokemonTypeSlotImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? slot = null,
    Object? type = null,
  }) {
    return _then(_$PokemonTypeSlotImpl(
      slot: null == slot
          ? _value.slot
          : slot // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as NamedResource,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonTypeSlotImpl implements _PokemonTypeSlot {
  const _$PokemonTypeSlotImpl(
      {@JsonKey(name: 'slot') required this.slot,
      @JsonKey(name: 'type') required this.type});

  factory _$PokemonTypeSlotImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonTypeSlotImplFromJson(json);

  @override
  @JsonKey(name: 'slot')
  final int slot;
  @override
  @JsonKey(name: 'type')
  final NamedResource type;

  @override
  String toString() {
    return 'PokemonTypeSlot(slot: $slot, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonTypeSlotImpl &&
            (identical(other.slot, slot) || other.slot == slot) &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, slot, type);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonTypeSlotImplCopyWith<_$PokemonTypeSlotImpl> get copyWith =>
      __$$PokemonTypeSlotImplCopyWithImpl<_$PokemonTypeSlotImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonTypeSlotImplToJson(
      this,
    );
  }
}

abstract class _PokemonTypeSlot implements PokemonTypeSlot {
  const factory _PokemonTypeSlot(
          {@JsonKey(name: 'slot') required final int slot,
          @JsonKey(name: 'type') required final NamedResource type}) =
      _$PokemonTypeSlotImpl;

  factory _PokemonTypeSlot.fromJson(Map<String, dynamic> json) =
      _$PokemonTypeSlotImpl.fromJson;

  @override
  @JsonKey(name: 'slot')
  int get slot;
  @override
  @JsonKey(name: 'type')
  NamedResource get type;
  @override
  @JsonKey(ignore: true)
  _$$PokemonTypeSlotImplCopyWith<_$PokemonTypeSlotImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonStat _$PokemonStatFromJson(Map<String, dynamic> json) {
  return _PokemonStat.fromJson(json);
}

/// @nodoc
mixin _$PokemonStat {
  @JsonKey(name: 'base_stat')
  int get baseStat => throw _privateConstructorUsedError;
  @JsonKey(name: 'effort')
  int get effort => throw _privateConstructorUsedError;
  @JsonKey(name: 'stat')
  NamedResource get stat => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PokemonStatCopyWith<PokemonStat> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonStatCopyWith<$Res> {
  factory $PokemonStatCopyWith(
          PokemonStat value, $Res Function(PokemonStat) then) =
      _$PokemonStatCopyWithImpl<$Res, PokemonStat>;
  @useResult
  $Res call(
      {@JsonKey(name: 'base_stat') int baseStat,
      @JsonKey(name: 'effort') int effort,
      @JsonKey(name: 'stat') NamedResource stat});

  $NamedResourceCopyWith<$Res> get stat;
}

/// @nodoc
class _$PokemonStatCopyWithImpl<$Res, $Val extends PokemonStat>
    implements $PokemonStatCopyWith<$Res> {
  _$PokemonStatCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseStat = null,
    Object? effort = null,
    Object? stat = null,
  }) {
    return _then(_value.copyWith(
      baseStat: null == baseStat
          ? _value.baseStat
          : baseStat // ignore: cast_nullable_to_non_nullable
              as int,
      effort: null == effort
          ? _value.effort
          : effort // ignore: cast_nullable_to_non_nullable
              as int,
      stat: null == stat
          ? _value.stat
          : stat // ignore: cast_nullable_to_non_nullable
              as NamedResource,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $NamedResourceCopyWith<$Res> get stat {
    return $NamedResourceCopyWith<$Res>(_value.stat, (value) {
      return _then(_value.copyWith(stat: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonStatImplCopyWith<$Res>
    implements $PokemonStatCopyWith<$Res> {
  factory _$$PokemonStatImplCopyWith(
          _$PokemonStatImpl value, $Res Function(_$PokemonStatImpl) then) =
      __$$PokemonStatImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'base_stat') int baseStat,
      @JsonKey(name: 'effort') int effort,
      @JsonKey(name: 'stat') NamedResource stat});

  @override
  $NamedResourceCopyWith<$Res> get stat;
}

/// @nodoc
class __$$PokemonStatImplCopyWithImpl<$Res>
    extends _$PokemonStatCopyWithImpl<$Res, _$PokemonStatImpl>
    implements _$$PokemonStatImplCopyWith<$Res> {
  __$$PokemonStatImplCopyWithImpl(
      _$PokemonStatImpl _value, $Res Function(_$PokemonStatImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseStat = null,
    Object? effort = null,
    Object? stat = null,
  }) {
    return _then(_$PokemonStatImpl(
      baseStat: null == baseStat
          ? _value.baseStat
          : baseStat // ignore: cast_nullable_to_non_nullable
              as int,
      effort: null == effort
          ? _value.effort
          : effort // ignore: cast_nullable_to_non_nullable
              as int,
      stat: null == stat
          ? _value.stat
          : stat // ignore: cast_nullable_to_non_nullable
              as NamedResource,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonStatImpl implements _PokemonStat {
  const _$PokemonStatImpl(
      {@JsonKey(name: 'base_stat') required this.baseStat,
      @JsonKey(name: 'effort') required this.effort,
      @JsonKey(name: 'stat') required this.stat});

  factory _$PokemonStatImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonStatImplFromJson(json);

  @override
  @JsonKey(name: 'base_stat')
  final int baseStat;
  @override
  @JsonKey(name: 'effort')
  final int effort;
  @override
  @JsonKey(name: 'stat')
  final NamedResource stat;

  @override
  String toString() {
    return 'PokemonStat(baseStat: $baseStat, effort: $effort, stat: $stat)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonStatImpl &&
            (identical(other.baseStat, baseStat) ||
                other.baseStat == baseStat) &&
            (identical(other.effort, effort) || other.effort == effort) &&
            (identical(other.stat, stat) || other.stat == stat));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, baseStat, effort, stat);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonStatImplCopyWith<_$PokemonStatImpl> get copyWith =>
      __$$PokemonStatImplCopyWithImpl<_$PokemonStatImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonStatImplToJson(
      this,
    );
  }
}

abstract class _PokemonStat implements PokemonStat {
  const factory _PokemonStat(
          {@JsonKey(name: 'base_stat') required final int baseStat,
          @JsonKey(name: 'effort') required final int effort,
          @JsonKey(name: 'stat') required final NamedResource stat}) =
      _$PokemonStatImpl;

  factory _PokemonStat.fromJson(Map<String, dynamic> json) =
      _$PokemonStatImpl.fromJson;

  @override
  @JsonKey(name: 'base_stat')
  int get baseStat;
  @override
  @JsonKey(name: 'effort')
  int get effort;
  @override
  @JsonKey(name: 'stat')
  NamedResource get stat;
  @override
  @JsonKey(ignore: true)
  _$$PokemonStatImplCopyWith<_$PokemonStatImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonAbilitySlot _$PokemonAbilitySlotFromJson(Map<String, dynamic> json) {
  return _PokemonAbilitySlot.fromJson(json);
}

/// @nodoc
mixin _$PokemonAbilitySlot {
  @JsonKey(name: 'is_hidden')
  bool get isHidden => throw _privateConstructorUsedError;
  @JsonKey(name: 'slot')
  int get slot => throw _privateConstructorUsedError;
  @JsonKey(name: 'ability')
  NamedResource get ability => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PokemonAbilitySlotCopyWith<PokemonAbilitySlot> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonAbilitySlotCopyWith<$Res> {
  factory $PokemonAbilitySlotCopyWith(
          PokemonAbilitySlot value, $Res Function(PokemonAbilitySlot) then) =
      _$PokemonAbilitySlotCopyWithImpl<$Res, PokemonAbilitySlot>;
  @useResult
  $Res call(
      {@JsonKey(name: 'is_hidden') bool isHidden,
      @JsonKey(name: 'slot') int slot,
      @JsonKey(name: 'ability') NamedResource ability});

  $NamedResourceCopyWith<$Res> get ability;
}

/// @nodoc
class _$PokemonAbilitySlotCopyWithImpl<$Res, $Val extends PokemonAbilitySlot>
    implements $PokemonAbilitySlotCopyWith<$Res> {
  _$PokemonAbilitySlotCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isHidden = null,
    Object? slot = null,
    Object? ability = null,
  }) {
    return _then(_value.copyWith(
      isHidden: null == isHidden
          ? _value.isHidden
          : isHidden // ignore: cast_nullable_to_non_nullable
              as bool,
      slot: null == slot
          ? _value.slot
          : slot // ignore: cast_nullable_to_non_nullable
              as int,
      ability: null == ability
          ? _value.ability
          : ability // ignore: cast_nullable_to_non_nullable
              as NamedResource,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $NamedResourceCopyWith<$Res> get ability {
    return $NamedResourceCopyWith<$Res>(_value.ability, (value) {
      return _then(_value.copyWith(ability: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonAbilitySlotImplCopyWith<$Res>
    implements $PokemonAbilitySlotCopyWith<$Res> {
  factory _$$PokemonAbilitySlotImplCopyWith(_$PokemonAbilitySlotImpl value,
          $Res Function(_$PokemonAbilitySlotImpl) then) =
      __$$PokemonAbilitySlotImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'is_hidden') bool isHidden,
      @JsonKey(name: 'slot') int slot,
      @JsonKey(name: 'ability') NamedResource ability});

  @override
  $NamedResourceCopyWith<$Res> get ability;
}

/// @nodoc
class __$$PokemonAbilitySlotImplCopyWithImpl<$Res>
    extends _$PokemonAbilitySlotCopyWithImpl<$Res, _$PokemonAbilitySlotImpl>
    implements _$$PokemonAbilitySlotImplCopyWith<$Res> {
  __$$PokemonAbilitySlotImplCopyWithImpl(_$PokemonAbilitySlotImpl _value,
      $Res Function(_$PokemonAbilitySlotImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isHidden = null,
    Object? slot = null,
    Object? ability = null,
  }) {
    return _then(_$PokemonAbilitySlotImpl(
      isHidden: null == isHidden
          ? _value.isHidden
          : isHidden // ignore: cast_nullable_to_non_nullable
              as bool,
      slot: null == slot
          ? _value.slot
          : slot // ignore: cast_nullable_to_non_nullable
              as int,
      ability: null == ability
          ? _value.ability
          : ability // ignore: cast_nullable_to_non_nullable
              as NamedResource,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonAbilitySlotImpl implements _PokemonAbilitySlot {
  const _$PokemonAbilitySlotImpl(
      {@JsonKey(name: 'is_hidden') required this.isHidden,
      @JsonKey(name: 'slot') required this.slot,
      @JsonKey(name: 'ability') required this.ability});

  factory _$PokemonAbilitySlotImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonAbilitySlotImplFromJson(json);

  @override
  @JsonKey(name: 'is_hidden')
  final bool isHidden;
  @override
  @JsonKey(name: 'slot')
  final int slot;
  @override
  @JsonKey(name: 'ability')
  final NamedResource ability;

  @override
  String toString() {
    return 'PokemonAbilitySlot(isHidden: $isHidden, slot: $slot, ability: $ability)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonAbilitySlotImpl &&
            (identical(other.isHidden, isHidden) ||
                other.isHidden == isHidden) &&
            (identical(other.slot, slot) || other.slot == slot) &&
            (identical(other.ability, ability) || other.ability == ability));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, isHidden, slot, ability);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonAbilitySlotImplCopyWith<_$PokemonAbilitySlotImpl> get copyWith =>
      __$$PokemonAbilitySlotImplCopyWithImpl<_$PokemonAbilitySlotImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonAbilitySlotImplToJson(
      this,
    );
  }
}

abstract class _PokemonAbilitySlot implements PokemonAbilitySlot {
  const factory _PokemonAbilitySlot(
          {@JsonKey(name: 'is_hidden') required final bool isHidden,
          @JsonKey(name: 'slot') required final int slot,
          @JsonKey(name: 'ability') required final NamedResource ability}) =
      _$PokemonAbilitySlotImpl;

  factory _PokemonAbilitySlot.fromJson(Map<String, dynamic> json) =
      _$PokemonAbilitySlotImpl.fromJson;

  @override
  @JsonKey(name: 'is_hidden')
  bool get isHidden;
  @override
  @JsonKey(name: 'slot')
  int get slot;
  @override
  @JsonKey(name: 'ability')
  NamedResource get ability;
  @override
  @JsonKey(ignore: true)
  _$$PokemonAbilitySlotImplCopyWith<_$PokemonAbilitySlotImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonSprites _$PokemonSpritesFromJson(Map<String, dynamic> json) {
  return _PokemonSprites.fromJson(json);
}

/// @nodoc
mixin _$PokemonSprites {
  @JsonKey(name: 'front_default')
  String? get frontDefault => throw _privateConstructorUsedError;
  @JsonKey(name: 'front_shiny')
  String? get frontShiny => throw _privateConstructorUsedError;
  @JsonKey(name: 'other')
  Map<String, dynamic>? get other => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PokemonSpritesCopyWith<PokemonSprites> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonSpritesCopyWith<$Res> {
  factory $PokemonSpritesCopyWith(
          PokemonSprites value, $Res Function(PokemonSprites) then) =
      _$PokemonSpritesCopyWithImpl<$Res, PokemonSprites>;
  @useResult
  $Res call(
      {@JsonKey(name: 'front_default') String? frontDefault,
      @JsonKey(name: 'front_shiny') String? frontShiny,
      @JsonKey(name: 'other') Map<String, dynamic>? other});
}

/// @nodoc
class _$PokemonSpritesCopyWithImpl<$Res, $Val extends PokemonSprites>
    implements $PokemonSpritesCopyWith<$Res> {
  _$PokemonSpritesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? frontDefault = freezed,
    Object? frontShiny = freezed,
    Object? other = freezed,
  }) {
    return _then(_value.copyWith(
      frontDefault: freezed == frontDefault
          ? _value.frontDefault
          : frontDefault // ignore: cast_nullable_to_non_nullable
              as String?,
      frontShiny: freezed == frontShiny
          ? _value.frontShiny
          : frontShiny // ignore: cast_nullable_to_non_nullable
              as String?,
      other: freezed == other
          ? _value.other
          : other // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PokemonSpritesImplCopyWith<$Res>
    implements $PokemonSpritesCopyWith<$Res> {
  factory _$$PokemonSpritesImplCopyWith(_$PokemonSpritesImpl value,
          $Res Function(_$PokemonSpritesImpl) then) =
      __$$PokemonSpritesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'front_default') String? frontDefault,
      @JsonKey(name: 'front_shiny') String? frontShiny,
      @JsonKey(name: 'other') Map<String, dynamic>? other});
}

/// @nodoc
class __$$PokemonSpritesImplCopyWithImpl<$Res>
    extends _$PokemonSpritesCopyWithImpl<$Res, _$PokemonSpritesImpl>
    implements _$$PokemonSpritesImplCopyWith<$Res> {
  __$$PokemonSpritesImplCopyWithImpl(
      _$PokemonSpritesImpl _value, $Res Function(_$PokemonSpritesImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? frontDefault = freezed,
    Object? frontShiny = freezed,
    Object? other = freezed,
  }) {
    return _then(_$PokemonSpritesImpl(
      frontDefault: freezed == frontDefault
          ? _value.frontDefault
          : frontDefault // ignore: cast_nullable_to_non_nullable
              as String?,
      frontShiny: freezed == frontShiny
          ? _value.frontShiny
          : frontShiny // ignore: cast_nullable_to_non_nullable
              as String?,
      other: freezed == other
          ? _value._other
          : other // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonSpritesImpl implements _PokemonSprites {
  const _$PokemonSpritesImpl(
      {@JsonKey(name: 'front_default') this.frontDefault,
      @JsonKey(name: 'front_shiny') this.frontShiny,
      @JsonKey(name: 'other') final Map<String, dynamic>? other})
      : _other = other;

  factory _$PokemonSpritesImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonSpritesImplFromJson(json);

  @override
  @JsonKey(name: 'front_default')
  final String? frontDefault;
  @override
  @JsonKey(name: 'front_shiny')
  final String? frontShiny;
  final Map<String, dynamic>? _other;
  @override
  @JsonKey(name: 'other')
  Map<String, dynamic>? get other {
    final value = _other;
    if (value == null) return null;
    if (_other is EqualUnmodifiableMapView) return _other;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'PokemonSprites(frontDefault: $frontDefault, frontShiny: $frontShiny, other: $other)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonSpritesImpl &&
            (identical(other.frontDefault, frontDefault) ||
                other.frontDefault == frontDefault) &&
            (identical(other.frontShiny, frontShiny) ||
                other.frontShiny == frontShiny) &&
            const DeepCollectionEquality().equals(other._other, this._other));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, frontDefault, frontShiny,
      const DeepCollectionEquality().hash(_other));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonSpritesImplCopyWith<_$PokemonSpritesImpl> get copyWith =>
      __$$PokemonSpritesImplCopyWithImpl<_$PokemonSpritesImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonSpritesImplToJson(
      this,
    );
  }
}

abstract class _PokemonSprites implements PokemonSprites {
  const factory _PokemonSprites(
          {@JsonKey(name: 'front_default') final String? frontDefault,
          @JsonKey(name: 'front_shiny') final String? frontShiny,
          @JsonKey(name: 'other') final Map<String, dynamic>? other}) =
      _$PokemonSpritesImpl;

  factory _PokemonSprites.fromJson(Map<String, dynamic> json) =
      _$PokemonSpritesImpl.fromJson;

  @override
  @JsonKey(name: 'front_default')
  String? get frontDefault;
  @override
  @JsonKey(name: 'front_shiny')
  String? get frontShiny;
  @override
  @JsonKey(name: 'other')
  Map<String, dynamic>? get other;
  @override
  @JsonKey(ignore: true)
  _$$PokemonSpritesImplCopyWith<_$PokemonSpritesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonMoveSlot _$PokemonMoveSlotFromJson(Map<String, dynamic> json) {
  return _PokemonMoveSlot.fromJson(json);
}

/// @nodoc
mixin _$PokemonMoveSlot {
  @JsonKey(name: 'move')
  NamedResource get move => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PokemonMoveSlotCopyWith<PokemonMoveSlot> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonMoveSlotCopyWith<$Res> {
  factory $PokemonMoveSlotCopyWith(
          PokemonMoveSlot value, $Res Function(PokemonMoveSlot) then) =
      _$PokemonMoveSlotCopyWithImpl<$Res, PokemonMoveSlot>;
  @useResult
  $Res call({@JsonKey(name: 'move') NamedResource move});

  $NamedResourceCopyWith<$Res> get move;
}

/// @nodoc
class _$PokemonMoveSlotCopyWithImpl<$Res, $Val extends PokemonMoveSlot>
    implements $PokemonMoveSlotCopyWith<$Res> {
  _$PokemonMoveSlotCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? move = null,
  }) {
    return _then(_value.copyWith(
      move: null == move
          ? _value.move
          : move // ignore: cast_nullable_to_non_nullable
              as NamedResource,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $NamedResourceCopyWith<$Res> get move {
    return $NamedResourceCopyWith<$Res>(_value.move, (value) {
      return _then(_value.copyWith(move: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonMoveSlotImplCopyWith<$Res>
    implements $PokemonMoveSlotCopyWith<$Res> {
  factory _$$PokemonMoveSlotImplCopyWith(_$PokemonMoveSlotImpl value,
          $Res Function(_$PokemonMoveSlotImpl) then) =
      __$$PokemonMoveSlotImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'move') NamedResource move});

  @override
  $NamedResourceCopyWith<$Res> get move;
}

/// @nodoc
class __$$PokemonMoveSlotImplCopyWithImpl<$Res>
    extends _$PokemonMoveSlotCopyWithImpl<$Res, _$PokemonMoveSlotImpl>
    implements _$$PokemonMoveSlotImplCopyWith<$Res> {
  __$$PokemonMoveSlotImplCopyWithImpl(
      _$PokemonMoveSlotImpl _value, $Res Function(_$PokemonMoveSlotImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? move = null,
  }) {
    return _then(_$PokemonMoveSlotImpl(
      move: null == move
          ? _value.move
          : move // ignore: cast_nullable_to_non_nullable
              as NamedResource,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonMoveSlotImpl implements _PokemonMoveSlot {
  const _$PokemonMoveSlotImpl({@JsonKey(name: 'move') required this.move});

  factory _$PokemonMoveSlotImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonMoveSlotImplFromJson(json);

  @override
  @JsonKey(name: 'move')
  final NamedResource move;

  @override
  String toString() {
    return 'PokemonMoveSlot(move: $move)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonMoveSlotImpl &&
            (identical(other.move, move) || other.move == move));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, move);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonMoveSlotImplCopyWith<_$PokemonMoveSlotImpl> get copyWith =>
      __$$PokemonMoveSlotImplCopyWithImpl<_$PokemonMoveSlotImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonMoveSlotImplToJson(
      this,
    );
  }
}

abstract class _PokemonMoveSlot implements PokemonMoveSlot {
  const factory _PokemonMoveSlot(
          {@JsonKey(name: 'move') required final NamedResource move}) =
      _$PokemonMoveSlotImpl;

  factory _PokemonMoveSlot.fromJson(Map<String, dynamic> json) =
      _$PokemonMoveSlotImpl.fromJson;

  @override
  @JsonKey(name: 'move')
  NamedResource get move;
  @override
  @JsonKey(ignore: true)
  _$$PokemonMoveSlotImplCopyWith<_$PokemonMoveSlotImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NamedResource _$NamedResourceFromJson(Map<String, dynamic> json) {
  return _NamedResource.fromJson(json);
}

/// @nodoc
mixin _$NamedResource {
  @JsonKey(name: 'name')
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'url')
  String get url => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NamedResourceCopyWith<NamedResource> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NamedResourceCopyWith<$Res> {
  factory $NamedResourceCopyWith(
          NamedResource value, $Res Function(NamedResource) then) =
      _$NamedResourceCopyWithImpl<$Res, NamedResource>;
  @useResult
  $Res call(
      {@JsonKey(name: 'name') String name, @JsonKey(name: 'url') String url});
}

/// @nodoc
class _$NamedResourceCopyWithImpl<$Res, $Val extends NamedResource>
    implements $NamedResourceCopyWith<$Res> {
  _$NamedResourceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? url = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NamedResourceImplCopyWith<$Res>
    implements $NamedResourceCopyWith<$Res> {
  factory _$$NamedResourceImplCopyWith(
          _$NamedResourceImpl value, $Res Function(_$NamedResourceImpl) then) =
      __$$NamedResourceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'name') String name, @JsonKey(name: 'url') String url});
}

/// @nodoc
class __$$NamedResourceImplCopyWithImpl<$Res>
    extends _$NamedResourceCopyWithImpl<$Res, _$NamedResourceImpl>
    implements _$$NamedResourceImplCopyWith<$Res> {
  __$$NamedResourceImplCopyWithImpl(
      _$NamedResourceImpl _value, $Res Function(_$NamedResourceImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? url = null,
  }) {
    return _then(_$NamedResourceImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NamedResourceImpl implements _NamedResource {
  const _$NamedResourceImpl(
      {@JsonKey(name: 'name') required this.name,
      @JsonKey(name: 'url') required this.url});

  factory _$NamedResourceImpl.fromJson(Map<String, dynamic> json) =>
      _$$NamedResourceImplFromJson(json);

  @override
  @JsonKey(name: 'name')
  final String name;
  @override
  @JsonKey(name: 'url')
  final String url;

  @override
  String toString() {
    return 'NamedResource(name: $name, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NamedResourceImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name, url);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NamedResourceImplCopyWith<_$NamedResourceImpl> get copyWith =>
      __$$NamedResourceImplCopyWithImpl<_$NamedResourceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NamedResourceImplToJson(
      this,
    );
  }
}

abstract class _NamedResource implements NamedResource {
  const factory _NamedResource(
      {@JsonKey(name: 'name') required final String name,
      @JsonKey(name: 'url') required final String url}) = _$NamedResourceImpl;

  factory _NamedResource.fromJson(Map<String, dynamic> json) =
      _$NamedResourceImpl.fromJson;

  @override
  @JsonKey(name: 'name')
  String get name;
  @override
  @JsonKey(name: 'url')
  String get url;
  @override
  @JsonKey(ignore: true)
  _$$NamedResourceImplCopyWith<_$NamedResourceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
