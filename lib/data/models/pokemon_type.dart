import 'package:freezed_annotation/freezed_annotation.dart';
import 'pokemon_detail.dart';
import 'pokemon_list_response.dart';

part 'pokemon_type.freezed.dart';
part 'pokemon_type.g.dart';

@freezed
class TypeListResponse with _$TypeListResponse {
  const factory TypeListResponse({
    @JsonKey(name: 'count') required int count,
    @JsonKey(name: 'results') required List<NamedResource> results,
  }) = _TypeListResponse;

  factory TypeListResponse.fromJson(Map<String, dynamic> json) =>
      _$TypeListResponseFromJson(json);
}

@freezed
class TypeDetail with _$TypeDetail {
  const factory TypeDetail({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'pokemon') required List<TypePokemonSlot> pokemon,
    @JsonKey(name: 'damage_relations') required TypeDamageRelations damageRelations,
  }) = _TypeDetail;

  factory TypeDetail.fromJson(Map<String, dynamic> json) =>
      _$TypeDetailFromJson(json);
}

@freezed
class TypePokemonSlot with _$TypePokemonSlot {
  const factory TypePokemonSlot({
    @JsonKey(name: 'slot') required int slot,
    @JsonKey(name: 'pokemon') required PokemonEntry pokemon,
  }) = _TypePokemonSlot;

  factory TypePokemonSlot.fromJson(Map<String, dynamic> json) =>
      _$TypePokemonSlotFromJson(json);
}

@freezed
class TypeDamageRelations with _$TypeDamageRelations {
  const factory TypeDamageRelations({
    @JsonKey(name: 'double_damage_from') required List<NamedResource> doubleDamageFrom,
    @JsonKey(name: 'double_damage_to') required List<NamedResource> doubleDamageTo,
    @JsonKey(name: 'half_damage_from') required List<NamedResource> halfDamageFrom,
    @JsonKey(name: 'half_damage_to') required List<NamedResource> halfDamageTo,
    @JsonKey(name: 'no_damage_from') required List<NamedResource> noDamageFrom,
    @JsonKey(name: 'no_damage_to') required List<NamedResource> noDamageTo,
  }) = _TypeDamageRelations;

  factory TypeDamageRelations.fromJson(Map<String, dynamic> json) =>
      _$TypeDamageRelationsFromJson(json);
}

@freezed
class TypeState with _$TypeState {
  const factory TypeState({
    required NamedResource type,
    required bool isSelected,
  }) = _TypeState;

  factory TypeState.fromJson(Map<String, dynamic> json) =>
      _$TypeStateFromJson(json);
}
