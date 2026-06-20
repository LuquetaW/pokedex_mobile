// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_type.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TypeListResponse _$TypeListResponseFromJson(Map<String, dynamic> json) {
  return _TypeListResponse.fromJson(json);
}

/// @nodoc
mixin _$TypeListResponse {
  @JsonKey(name: 'count')
  int get count => throw _privateConstructorUsedError;
  @JsonKey(name: 'results')
  List<NamedResource> get results => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TypeListResponseCopyWith<TypeListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TypeListResponseCopyWith<$Res> {
  factory $TypeListResponseCopyWith(
          TypeListResponse value, $Res Function(TypeListResponse) then) =
      _$TypeListResponseCopyWithImpl<$Res, TypeListResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'count') int count,
      @JsonKey(name: 'results') List<NamedResource> results});
}

/// @nodoc
class _$TypeListResponseCopyWithImpl<$Res, $Val extends TypeListResponse>
    implements $TypeListResponseCopyWith<$Res> {
  _$TypeListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = null,
    Object? results = null,
  }) {
    return _then(_value.copyWith(
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      results: null == results
          ? _value.results
          : results // ignore: cast_nullable_to_non_nullable
              as List<NamedResource>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TypeListResponseImplCopyWith<$Res>
    implements $TypeListResponseCopyWith<$Res> {
  factory _$$TypeListResponseImplCopyWith(_$TypeListResponseImpl value,
          $Res Function(_$TypeListResponseImpl) then) =
      __$$TypeListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'count') int count,
      @JsonKey(name: 'results') List<NamedResource> results});
}

/// @nodoc
class __$$TypeListResponseImplCopyWithImpl<$Res>
    extends _$TypeListResponseCopyWithImpl<$Res, _$TypeListResponseImpl>
    implements _$$TypeListResponseImplCopyWith<$Res> {
  __$$TypeListResponseImplCopyWithImpl(_$TypeListResponseImpl _value,
      $Res Function(_$TypeListResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = null,
    Object? results = null,
  }) {
    return _then(_$TypeListResponseImpl(
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      results: null == results
          ? _value._results
          : results // ignore: cast_nullable_to_non_nullable
              as List<NamedResource>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TypeListResponseImpl implements _TypeListResponse {
  const _$TypeListResponseImpl(
      {@JsonKey(name: 'count') required this.count,
      @JsonKey(name: 'results') required final List<NamedResource> results})
      : _results = results;

  factory _$TypeListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TypeListResponseImplFromJson(json);

  @override
  @JsonKey(name: 'count')
  final int count;
  final List<NamedResource> _results;
  @override
  @JsonKey(name: 'results')
  List<NamedResource> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  String toString() {
    return 'TypeListResponse(count: $count, results: $results)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TypeListResponseImpl &&
            (identical(other.count, count) || other.count == count) &&
            const DeepCollectionEquality().equals(other._results, _results));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, count, const DeepCollectionEquality().hash(_results));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TypeListResponseImplCopyWith<_$TypeListResponseImpl> get copyWith =>
      __$$TypeListResponseImplCopyWithImpl<_$TypeListResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TypeListResponseImplToJson(
      this,
    );
  }
}

abstract class _TypeListResponse implements TypeListResponse {
  const factory _TypeListResponse(
      {@JsonKey(name: 'count') required final int count,
      @JsonKey(name: 'results')
      required final List<NamedResource> results}) = _$TypeListResponseImpl;

  factory _TypeListResponse.fromJson(Map<String, dynamic> json) =
      _$TypeListResponseImpl.fromJson;

  @override
  @JsonKey(name: 'count')
  int get count;
  @override
  @JsonKey(name: 'results')
  List<NamedResource> get results;
  @override
  @JsonKey(ignore: true)
  _$$TypeListResponseImplCopyWith<_$TypeListResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TypeDetail _$TypeDetailFromJson(Map<String, dynamic> json) {
  return _TypeDetail.fromJson(json);
}

/// @nodoc
mixin _$TypeDetail {
  @JsonKey(name: 'id')
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'name')
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'pokemon')
  List<TypePokemonSlot> get pokemon => throw _privateConstructorUsedError;
  @JsonKey(name: 'damage_relations')
  TypeDamageRelations get damageRelations => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TypeDetailCopyWith<TypeDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TypeDetailCopyWith<$Res> {
  factory $TypeDetailCopyWith(
          TypeDetail value, $Res Function(TypeDetail) then) =
      _$TypeDetailCopyWithImpl<$Res, TypeDetail>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int id,
      @JsonKey(name: 'name') String name,
      @JsonKey(name: 'pokemon') List<TypePokemonSlot> pokemon,
      @JsonKey(name: 'damage_relations') TypeDamageRelations damageRelations});

  $TypeDamageRelationsCopyWith<$Res> get damageRelations;
}

/// @nodoc
class _$TypeDetailCopyWithImpl<$Res, $Val extends TypeDetail>
    implements $TypeDetailCopyWith<$Res> {
  _$TypeDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? pokemon = null,
    Object? damageRelations = null,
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
      pokemon: null == pokemon
          ? _value.pokemon
          : pokemon // ignore: cast_nullable_to_non_nullable
              as List<TypePokemonSlot>,
      damageRelations: null == damageRelations
          ? _value.damageRelations
          : damageRelations // ignore: cast_nullable_to_non_nullable
              as TypeDamageRelations,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $TypeDamageRelationsCopyWith<$Res> get damageRelations {
    return $TypeDamageRelationsCopyWith<$Res>(_value.damageRelations, (value) {
      return _then(_value.copyWith(damageRelations: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TypeDetailImplCopyWith<$Res>
    implements $TypeDetailCopyWith<$Res> {
  factory _$$TypeDetailImplCopyWith(
          _$TypeDetailImpl value, $Res Function(_$TypeDetailImpl) then) =
      __$$TypeDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int id,
      @JsonKey(name: 'name') String name,
      @JsonKey(name: 'pokemon') List<TypePokemonSlot> pokemon,
      @JsonKey(name: 'damage_relations') TypeDamageRelations damageRelations});

  @override
  $TypeDamageRelationsCopyWith<$Res> get damageRelations;
}

/// @nodoc
class __$$TypeDetailImplCopyWithImpl<$Res>
    extends _$TypeDetailCopyWithImpl<$Res, _$TypeDetailImpl>
    implements _$$TypeDetailImplCopyWith<$Res> {
  __$$TypeDetailImplCopyWithImpl(
      _$TypeDetailImpl _value, $Res Function(_$TypeDetailImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? pokemon = null,
    Object? damageRelations = null,
  }) {
    return _then(_$TypeDetailImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      pokemon: null == pokemon
          ? _value._pokemon
          : pokemon // ignore: cast_nullable_to_non_nullable
              as List<TypePokemonSlot>,
      damageRelations: null == damageRelations
          ? _value.damageRelations
          : damageRelations // ignore: cast_nullable_to_non_nullable
              as TypeDamageRelations,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TypeDetailImpl implements _TypeDetail {
  const _$TypeDetailImpl(
      {@JsonKey(name: 'id') required this.id,
      @JsonKey(name: 'name') required this.name,
      @JsonKey(name: 'pokemon') required final List<TypePokemonSlot> pokemon,
      @JsonKey(name: 'damage_relations') required this.damageRelations})
      : _pokemon = pokemon;

  factory _$TypeDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$TypeDetailImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int id;
  @override
  @JsonKey(name: 'name')
  final String name;
  final List<TypePokemonSlot> _pokemon;
  @override
  @JsonKey(name: 'pokemon')
  List<TypePokemonSlot> get pokemon {
    if (_pokemon is EqualUnmodifiableListView) return _pokemon;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pokemon);
  }

  @override
  @JsonKey(name: 'damage_relations')
  final TypeDamageRelations damageRelations;

  @override
  String toString() {
    return 'TypeDetail(id: $id, name: $name, pokemon: $pokemon, damageRelations: $damageRelations)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TypeDetailImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other._pokemon, _pokemon) &&
            (identical(other.damageRelations, damageRelations) ||
                other.damageRelations == damageRelations));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name,
      const DeepCollectionEquality().hash(_pokemon), damageRelations);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TypeDetailImplCopyWith<_$TypeDetailImpl> get copyWith =>
      __$$TypeDetailImplCopyWithImpl<_$TypeDetailImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TypeDetailImplToJson(
      this,
    );
  }
}

abstract class _TypeDetail implements TypeDetail {
  const factory _TypeDetail(
      {@JsonKey(name: 'id') required final int id,
      @JsonKey(name: 'name') required final String name,
      @JsonKey(name: 'pokemon') required final List<TypePokemonSlot> pokemon,
      @JsonKey(name: 'damage_relations')
      required final TypeDamageRelations damageRelations}) = _$TypeDetailImpl;

  factory _TypeDetail.fromJson(Map<String, dynamic> json) =
      _$TypeDetailImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  int get id;
  @override
  @JsonKey(name: 'name')
  String get name;
  @override
  @JsonKey(name: 'pokemon')
  List<TypePokemonSlot> get pokemon;
  @override
  @JsonKey(name: 'damage_relations')
  TypeDamageRelations get damageRelations;
  @override
  @JsonKey(ignore: true)
  _$$TypeDetailImplCopyWith<_$TypeDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TypePokemonSlot _$TypePokemonSlotFromJson(Map<String, dynamic> json) {
  return _TypePokemonSlot.fromJson(json);
}

/// @nodoc
mixin _$TypePokemonSlot {
  @JsonKey(name: 'slot')
  int get slot => throw _privateConstructorUsedError;
  @JsonKey(name: 'pokemon')
  PokemonEntry get pokemon => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TypePokemonSlotCopyWith<TypePokemonSlot> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TypePokemonSlotCopyWith<$Res> {
  factory $TypePokemonSlotCopyWith(
          TypePokemonSlot value, $Res Function(TypePokemonSlot) then) =
      _$TypePokemonSlotCopyWithImpl<$Res, TypePokemonSlot>;
  @useResult
  $Res call(
      {@JsonKey(name: 'slot') int slot,
      @JsonKey(name: 'pokemon') PokemonEntry pokemon});

  $PokemonEntryCopyWith<$Res> get pokemon;
}

/// @nodoc
class _$TypePokemonSlotCopyWithImpl<$Res, $Val extends TypePokemonSlot>
    implements $TypePokemonSlotCopyWith<$Res> {
  _$TypePokemonSlotCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? slot = null,
    Object? pokemon = null,
  }) {
    return _then(_value.copyWith(
      slot: null == slot
          ? _value.slot
          : slot // ignore: cast_nullable_to_non_nullable
              as int,
      pokemon: null == pokemon
          ? _value.pokemon
          : pokemon // ignore: cast_nullable_to_non_nullable
              as PokemonEntry,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PokemonEntryCopyWith<$Res> get pokemon {
    return $PokemonEntryCopyWith<$Res>(_value.pokemon, (value) {
      return _then(_value.copyWith(pokemon: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TypePokemonSlotImplCopyWith<$Res>
    implements $TypePokemonSlotCopyWith<$Res> {
  factory _$$TypePokemonSlotImplCopyWith(_$TypePokemonSlotImpl value,
          $Res Function(_$TypePokemonSlotImpl) then) =
      __$$TypePokemonSlotImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'slot') int slot,
      @JsonKey(name: 'pokemon') PokemonEntry pokemon});

  @override
  $PokemonEntryCopyWith<$Res> get pokemon;
}

/// @nodoc
class __$$TypePokemonSlotImplCopyWithImpl<$Res>
    extends _$TypePokemonSlotCopyWithImpl<$Res, _$TypePokemonSlotImpl>
    implements _$$TypePokemonSlotImplCopyWith<$Res> {
  __$$TypePokemonSlotImplCopyWithImpl(
      _$TypePokemonSlotImpl _value, $Res Function(_$TypePokemonSlotImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? slot = null,
    Object? pokemon = null,
  }) {
    return _then(_$TypePokemonSlotImpl(
      slot: null == slot
          ? _value.slot
          : slot // ignore: cast_nullable_to_non_nullable
              as int,
      pokemon: null == pokemon
          ? _value.pokemon
          : pokemon // ignore: cast_nullable_to_non_nullable
              as PokemonEntry,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TypePokemonSlotImpl implements _TypePokemonSlot {
  const _$TypePokemonSlotImpl(
      {@JsonKey(name: 'slot') required this.slot,
      @JsonKey(name: 'pokemon') required this.pokemon});

  factory _$TypePokemonSlotImpl.fromJson(Map<String, dynamic> json) =>
      _$$TypePokemonSlotImplFromJson(json);

  @override
  @JsonKey(name: 'slot')
  final int slot;
  @override
  @JsonKey(name: 'pokemon')
  final PokemonEntry pokemon;

  @override
  String toString() {
    return 'TypePokemonSlot(slot: $slot, pokemon: $pokemon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TypePokemonSlotImpl &&
            (identical(other.slot, slot) || other.slot == slot) &&
            (identical(other.pokemon, pokemon) || other.pokemon == pokemon));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, slot, pokemon);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TypePokemonSlotImplCopyWith<_$TypePokemonSlotImpl> get copyWith =>
      __$$TypePokemonSlotImplCopyWithImpl<_$TypePokemonSlotImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TypePokemonSlotImplToJson(
      this,
    );
  }
}

abstract class _TypePokemonSlot implements TypePokemonSlot {
  const factory _TypePokemonSlot(
          {@JsonKey(name: 'slot') required final int slot,
          @JsonKey(name: 'pokemon') required final PokemonEntry pokemon}) =
      _$TypePokemonSlotImpl;

  factory _TypePokemonSlot.fromJson(Map<String, dynamic> json) =
      _$TypePokemonSlotImpl.fromJson;

  @override
  @JsonKey(name: 'slot')
  int get slot;
  @override
  @JsonKey(name: 'pokemon')
  PokemonEntry get pokemon;
  @override
  @JsonKey(ignore: true)
  _$$TypePokemonSlotImplCopyWith<_$TypePokemonSlotImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TypeDamageRelations _$TypeDamageRelationsFromJson(Map<String, dynamic> json) {
  return _TypeDamageRelations.fromJson(json);
}

/// @nodoc
mixin _$TypeDamageRelations {
  @JsonKey(name: 'double_damage_from')
  List<NamedResource> get doubleDamageFrom =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'double_damage_to')
  List<NamedResource> get doubleDamageTo => throw _privateConstructorUsedError;
  @JsonKey(name: 'half_damage_from')
  List<NamedResource> get halfDamageFrom => throw _privateConstructorUsedError;
  @JsonKey(name: 'half_damage_to')
  List<NamedResource> get halfDamageTo => throw _privateConstructorUsedError;
  @JsonKey(name: 'no_damage_from')
  List<NamedResource> get noDamageFrom => throw _privateConstructorUsedError;
  @JsonKey(name: 'no_damage_to')
  List<NamedResource> get noDamageTo => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TypeDamageRelationsCopyWith<TypeDamageRelations> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TypeDamageRelationsCopyWith<$Res> {
  factory $TypeDamageRelationsCopyWith(
          TypeDamageRelations value, $Res Function(TypeDamageRelations) then) =
      _$TypeDamageRelationsCopyWithImpl<$Res, TypeDamageRelations>;
  @useResult
  $Res call(
      {@JsonKey(name: 'double_damage_from')
      List<NamedResource> doubleDamageFrom,
      @JsonKey(name: 'double_damage_to') List<NamedResource> doubleDamageTo,
      @JsonKey(name: 'half_damage_from') List<NamedResource> halfDamageFrom,
      @JsonKey(name: 'half_damage_to') List<NamedResource> halfDamageTo,
      @JsonKey(name: 'no_damage_from') List<NamedResource> noDamageFrom,
      @JsonKey(name: 'no_damage_to') List<NamedResource> noDamageTo});
}

/// @nodoc
class _$TypeDamageRelationsCopyWithImpl<$Res, $Val extends TypeDamageRelations>
    implements $TypeDamageRelationsCopyWith<$Res> {
  _$TypeDamageRelationsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? doubleDamageFrom = null,
    Object? doubleDamageTo = null,
    Object? halfDamageFrom = null,
    Object? halfDamageTo = null,
    Object? noDamageFrom = null,
    Object? noDamageTo = null,
  }) {
    return _then(_value.copyWith(
      doubleDamageFrom: null == doubleDamageFrom
          ? _value.doubleDamageFrom
          : doubleDamageFrom // ignore: cast_nullable_to_non_nullable
              as List<NamedResource>,
      doubleDamageTo: null == doubleDamageTo
          ? _value.doubleDamageTo
          : doubleDamageTo // ignore: cast_nullable_to_non_nullable
              as List<NamedResource>,
      halfDamageFrom: null == halfDamageFrom
          ? _value.halfDamageFrom
          : halfDamageFrom // ignore: cast_nullable_to_non_nullable
              as List<NamedResource>,
      halfDamageTo: null == halfDamageTo
          ? _value.halfDamageTo
          : halfDamageTo // ignore: cast_nullable_to_non_nullable
              as List<NamedResource>,
      noDamageFrom: null == noDamageFrom
          ? _value.noDamageFrom
          : noDamageFrom // ignore: cast_nullable_to_non_nullable
              as List<NamedResource>,
      noDamageTo: null == noDamageTo
          ? _value.noDamageTo
          : noDamageTo // ignore: cast_nullable_to_non_nullable
              as List<NamedResource>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TypeDamageRelationsImplCopyWith<$Res>
    implements $TypeDamageRelationsCopyWith<$Res> {
  factory _$$TypeDamageRelationsImplCopyWith(_$TypeDamageRelationsImpl value,
          $Res Function(_$TypeDamageRelationsImpl) then) =
      __$$TypeDamageRelationsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'double_damage_from')
      List<NamedResource> doubleDamageFrom,
      @JsonKey(name: 'double_damage_to') List<NamedResource> doubleDamageTo,
      @JsonKey(name: 'half_damage_from') List<NamedResource> halfDamageFrom,
      @JsonKey(name: 'half_damage_to') List<NamedResource> halfDamageTo,
      @JsonKey(name: 'no_damage_from') List<NamedResource> noDamageFrom,
      @JsonKey(name: 'no_damage_to') List<NamedResource> noDamageTo});
}

/// @nodoc
class __$$TypeDamageRelationsImplCopyWithImpl<$Res>
    extends _$TypeDamageRelationsCopyWithImpl<$Res, _$TypeDamageRelationsImpl>
    implements _$$TypeDamageRelationsImplCopyWith<$Res> {
  __$$TypeDamageRelationsImplCopyWithImpl(_$TypeDamageRelationsImpl _value,
      $Res Function(_$TypeDamageRelationsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? doubleDamageFrom = null,
    Object? doubleDamageTo = null,
    Object? halfDamageFrom = null,
    Object? halfDamageTo = null,
    Object? noDamageFrom = null,
    Object? noDamageTo = null,
  }) {
    return _then(_$TypeDamageRelationsImpl(
      doubleDamageFrom: null == doubleDamageFrom
          ? _value._doubleDamageFrom
          : doubleDamageFrom // ignore: cast_nullable_to_non_nullable
              as List<NamedResource>,
      doubleDamageTo: null == doubleDamageTo
          ? _value._doubleDamageTo
          : doubleDamageTo // ignore: cast_nullable_to_non_nullable
              as List<NamedResource>,
      halfDamageFrom: null == halfDamageFrom
          ? _value._halfDamageFrom
          : halfDamageFrom // ignore: cast_nullable_to_non_nullable
              as List<NamedResource>,
      halfDamageTo: null == halfDamageTo
          ? _value._halfDamageTo
          : halfDamageTo // ignore: cast_nullable_to_non_nullable
              as List<NamedResource>,
      noDamageFrom: null == noDamageFrom
          ? _value._noDamageFrom
          : noDamageFrom // ignore: cast_nullable_to_non_nullable
              as List<NamedResource>,
      noDamageTo: null == noDamageTo
          ? _value._noDamageTo
          : noDamageTo // ignore: cast_nullable_to_non_nullable
              as List<NamedResource>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TypeDamageRelationsImpl implements _TypeDamageRelations {
  const _$TypeDamageRelationsImpl(
      {@JsonKey(name: 'double_damage_from')
      required final List<NamedResource> doubleDamageFrom,
      @JsonKey(name: 'double_damage_to')
      required final List<NamedResource> doubleDamageTo,
      @JsonKey(name: 'half_damage_from')
      required final List<NamedResource> halfDamageFrom,
      @JsonKey(name: 'half_damage_to')
      required final List<NamedResource> halfDamageTo,
      @JsonKey(name: 'no_damage_from')
      required final List<NamedResource> noDamageFrom,
      @JsonKey(name: 'no_damage_to')
      required final List<NamedResource> noDamageTo})
      : _doubleDamageFrom = doubleDamageFrom,
        _doubleDamageTo = doubleDamageTo,
        _halfDamageFrom = halfDamageFrom,
        _halfDamageTo = halfDamageTo,
        _noDamageFrom = noDamageFrom,
        _noDamageTo = noDamageTo;

  factory _$TypeDamageRelationsImpl.fromJson(Map<String, dynamic> json) =>
      _$$TypeDamageRelationsImplFromJson(json);

  final List<NamedResource> _doubleDamageFrom;
  @override
  @JsonKey(name: 'double_damage_from')
  List<NamedResource> get doubleDamageFrom {
    if (_doubleDamageFrom is EqualUnmodifiableListView)
      return _doubleDamageFrom;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_doubleDamageFrom);
  }

  final List<NamedResource> _doubleDamageTo;
  @override
  @JsonKey(name: 'double_damage_to')
  List<NamedResource> get doubleDamageTo {
    if (_doubleDamageTo is EqualUnmodifiableListView) return _doubleDamageTo;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_doubleDamageTo);
  }

  final List<NamedResource> _halfDamageFrom;
  @override
  @JsonKey(name: 'half_damage_from')
  List<NamedResource> get halfDamageFrom {
    if (_halfDamageFrom is EqualUnmodifiableListView) return _halfDamageFrom;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_halfDamageFrom);
  }

  final List<NamedResource> _halfDamageTo;
  @override
  @JsonKey(name: 'half_damage_to')
  List<NamedResource> get halfDamageTo {
    if (_halfDamageTo is EqualUnmodifiableListView) return _halfDamageTo;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_halfDamageTo);
  }

  final List<NamedResource> _noDamageFrom;
  @override
  @JsonKey(name: 'no_damage_from')
  List<NamedResource> get noDamageFrom {
    if (_noDamageFrom is EqualUnmodifiableListView) return _noDamageFrom;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_noDamageFrom);
  }

  final List<NamedResource> _noDamageTo;
  @override
  @JsonKey(name: 'no_damage_to')
  List<NamedResource> get noDamageTo {
    if (_noDamageTo is EqualUnmodifiableListView) return _noDamageTo;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_noDamageTo);
  }

  @override
  String toString() {
    return 'TypeDamageRelations(doubleDamageFrom: $doubleDamageFrom, doubleDamageTo: $doubleDamageTo, halfDamageFrom: $halfDamageFrom, halfDamageTo: $halfDamageTo, noDamageFrom: $noDamageFrom, noDamageTo: $noDamageTo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TypeDamageRelationsImpl &&
            const DeepCollectionEquality()
                .equals(other._doubleDamageFrom, _doubleDamageFrom) &&
            const DeepCollectionEquality()
                .equals(other._doubleDamageTo, _doubleDamageTo) &&
            const DeepCollectionEquality()
                .equals(other._halfDamageFrom, _halfDamageFrom) &&
            const DeepCollectionEquality()
                .equals(other._halfDamageTo, _halfDamageTo) &&
            const DeepCollectionEquality()
                .equals(other._noDamageFrom, _noDamageFrom) &&
            const DeepCollectionEquality()
                .equals(other._noDamageTo, _noDamageTo));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_doubleDamageFrom),
      const DeepCollectionEquality().hash(_doubleDamageTo),
      const DeepCollectionEquality().hash(_halfDamageFrom),
      const DeepCollectionEquality().hash(_halfDamageTo),
      const DeepCollectionEquality().hash(_noDamageFrom),
      const DeepCollectionEquality().hash(_noDamageTo));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TypeDamageRelationsImplCopyWith<_$TypeDamageRelationsImpl> get copyWith =>
      __$$TypeDamageRelationsImplCopyWithImpl<_$TypeDamageRelationsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TypeDamageRelationsImplToJson(
      this,
    );
  }
}

abstract class _TypeDamageRelations implements TypeDamageRelations {
  const factory _TypeDamageRelations(
          {@JsonKey(name: 'double_damage_from')
          required final List<NamedResource> doubleDamageFrom,
          @JsonKey(name: 'double_damage_to')
          required final List<NamedResource> doubleDamageTo,
          @JsonKey(name: 'half_damage_from')
          required final List<NamedResource> halfDamageFrom,
          @JsonKey(name: 'half_damage_to')
          required final List<NamedResource> halfDamageTo,
          @JsonKey(name: 'no_damage_from')
          required final List<NamedResource> noDamageFrom,
          @JsonKey(name: 'no_damage_to')
          required final List<NamedResource> noDamageTo}) =
      _$TypeDamageRelationsImpl;

  factory _TypeDamageRelations.fromJson(Map<String, dynamic> json) =
      _$TypeDamageRelationsImpl.fromJson;

  @override
  @JsonKey(name: 'double_damage_from')
  List<NamedResource> get doubleDamageFrom;
  @override
  @JsonKey(name: 'double_damage_to')
  List<NamedResource> get doubleDamageTo;
  @override
  @JsonKey(name: 'half_damage_from')
  List<NamedResource> get halfDamageFrom;
  @override
  @JsonKey(name: 'half_damage_to')
  List<NamedResource> get halfDamageTo;
  @override
  @JsonKey(name: 'no_damage_from')
  List<NamedResource> get noDamageFrom;
  @override
  @JsonKey(name: 'no_damage_to')
  List<NamedResource> get noDamageTo;
  @override
  @JsonKey(ignore: true)
  _$$TypeDamageRelationsImplCopyWith<_$TypeDamageRelationsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TypeState _$TypeStateFromJson(Map<String, dynamic> json) {
  return _TypeState.fromJson(json);
}

/// @nodoc
mixin _$TypeState {
  NamedResource get type => throw _privateConstructorUsedError;
  bool get isSelected => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TypeStateCopyWith<TypeState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TypeStateCopyWith<$Res> {
  factory $TypeStateCopyWith(TypeState value, $Res Function(TypeState) then) =
      _$TypeStateCopyWithImpl<$Res, TypeState>;
  @useResult
  $Res call({NamedResource type, bool isSelected});

  $NamedResourceCopyWith<$Res> get type;
}

/// @nodoc
class _$TypeStateCopyWithImpl<$Res, $Val extends TypeState>
    implements $TypeStateCopyWith<$Res> {
  _$TypeStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? isSelected = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as NamedResource,
      isSelected: null == isSelected
          ? _value.isSelected
          : isSelected // ignore: cast_nullable_to_non_nullable
              as bool,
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
abstract class _$$TypeStateImplCopyWith<$Res>
    implements $TypeStateCopyWith<$Res> {
  factory _$$TypeStateImplCopyWith(
          _$TypeStateImpl value, $Res Function(_$TypeStateImpl) then) =
      __$$TypeStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({NamedResource type, bool isSelected});

  @override
  $NamedResourceCopyWith<$Res> get type;
}

/// @nodoc
class __$$TypeStateImplCopyWithImpl<$Res>
    extends _$TypeStateCopyWithImpl<$Res, _$TypeStateImpl>
    implements _$$TypeStateImplCopyWith<$Res> {
  __$$TypeStateImplCopyWithImpl(
      _$TypeStateImpl _value, $Res Function(_$TypeStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? isSelected = null,
  }) {
    return _then(_$TypeStateImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as NamedResource,
      isSelected: null == isSelected
          ? _value.isSelected
          : isSelected // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TypeStateImpl implements _TypeState {
  const _$TypeStateImpl({required this.type, required this.isSelected});

  factory _$TypeStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TypeStateImplFromJson(json);

  @override
  final NamedResource type;
  @override
  final bool isSelected;

  @override
  String toString() {
    return 'TypeState(type: $type, isSelected: $isSelected)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TypeStateImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isSelected, isSelected) ||
                other.isSelected == isSelected));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, type, isSelected);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TypeStateImplCopyWith<_$TypeStateImpl> get copyWith =>
      __$$TypeStateImplCopyWithImpl<_$TypeStateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TypeStateImplToJson(
      this,
    );
  }
}

abstract class _TypeState implements TypeState {
  const factory _TypeState(
      {required final NamedResource type,
      required final bool isSelected}) = _$TypeStateImpl;

  factory _TypeState.fromJson(Map<String, dynamic> json) =
      _$TypeStateImpl.fromJson;

  @override
  NamedResource get type;
  @override
  bool get isSelected;
  @override
  @JsonKey(ignore: true)
  _$$TypeStateImplCopyWith<_$TypeStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
