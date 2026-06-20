import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_detail.freezed.dart';
part 'pokemon_detail.g.dart';

@freezed
class PokemonDetail with _$PokemonDetail {
  const factory PokemonDetail({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'base_experience') int? baseExperience,
    @JsonKey(name: 'height') required int height,
    @JsonKey(name: 'weight') required int weight,
    @JsonKey(name: 'order') required int order,
    @JsonKey(name: 'types') required List<PokemonTypeSlot> types,
    @JsonKey(name: 'stats') required List<PokemonStat> stats,
    @JsonKey(name: 'abilities') required List<PokemonAbilitySlot> abilities,
    @JsonKey(name: 'sprites') required PokemonSprites sprites,
    @JsonKey(name: 'moves') required List<PokemonMoveSlot> moves,
  }) = _PokemonDetail;

  factory PokemonDetail.fromJson(Map<String, dynamic> json) =>
      _$PokemonDetailFromJson(json);
}

@freezed
class PokemonTypeSlot with _$PokemonTypeSlot {
  const factory PokemonTypeSlot({
    @JsonKey(name: 'slot') required int slot,
    @JsonKey(name: 'type') required NamedResource type,
  }) = _PokemonTypeSlot;

  factory PokemonTypeSlot.fromJson(Map<String, dynamic> json) =>
      _$PokemonTypeSlotFromJson(json);
}

@freezed
class PokemonStat with _$PokemonStat {
  const factory PokemonStat({
    @JsonKey(name: 'base_stat') required int baseStat,
    @JsonKey(name: 'effort') required int effort,
    @JsonKey(name: 'stat') required NamedResource stat,
  }) = _PokemonStat;

  factory PokemonStat.fromJson(Map<String, dynamic> json) =>
      _$PokemonStatFromJson(json);
}

@freezed
class PokemonAbilitySlot with _$PokemonAbilitySlot {
  const factory PokemonAbilitySlot({
    @JsonKey(name: 'is_hidden') required bool isHidden,
    @JsonKey(name: 'slot') required int slot,
    @JsonKey(name: 'ability') required NamedResource ability,
  }) = _PokemonAbilitySlot;

  factory PokemonAbilitySlot.fromJson(Map<String, dynamic> json) =>
      _$PokemonAbilitySlotFromJson(json);
}

@freezed
class PokemonSprites with _$PokemonSprites {
  const factory PokemonSprites({
    @JsonKey(name: 'front_default') String? frontDefault,
    @JsonKey(name: 'front_shiny') String? frontShiny,
    @JsonKey(name: 'other') Map<String, dynamic>? other,
  }) = _PokemonSprites;

  factory PokemonSprites.fromJson(Map<String, dynamic> json) =>
      _$PokemonSpritesFromJson(json);
}

@freezed
class PokemonMoveSlot with _$PokemonMoveSlot {
  const factory PokemonMoveSlot({
    @JsonKey(name: 'move') required NamedResource move,
  }) = _PokemonMoveSlot;

  factory PokemonMoveSlot.fromJson(Map<String, dynamic> json) =>
      _$PokemonMoveSlotFromJson(json);
}

@freezed
class NamedResource with _$NamedResource {
  const factory NamedResource({
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'url') required String url,
  }) = _NamedResource;

  factory NamedResource.fromJson(Map<String, dynamic> json) =>
      _$NamedResourceFromJson(json);
}
