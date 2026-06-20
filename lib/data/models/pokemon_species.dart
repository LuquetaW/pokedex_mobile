import 'package:freezed_annotation/freezed_annotation.dart';
import 'pokemon_detail.dart';

part 'pokemon_species.freezed.dart';
part 'pokemon_species.g.dart';

@freezed
class PokemonSpecies with _$PokemonSpecies {
  const factory PokemonSpecies({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'is_legendary') required bool isLegendary,
    @JsonKey(name: 'is_mythical') required bool isMythical,
    @JsonKey(name: 'capture_rate') required int captureRate,
    @JsonKey(name: 'base_happiness') int? baseHappiness,
    @JsonKey(name: 'generation') required NamedResource generation,
    @JsonKey(name: 'flavor_text_entries') required List<FlavorTextEntry> flavorTextEntries,
    @JsonKey(name: 'genera') required List<Genus> genera,
  }) = _PokemonSpecies;

  factory PokemonSpecies.fromJson(Map<String, dynamic> json) =>
      _$PokemonSpeciesFromJson(json);
}

@freezed
class FlavorTextEntry with _$FlavorTextEntry {
  const factory FlavorTextEntry({
    @JsonKey(name: 'flavor_text') required String flavorText,
    @JsonKey(name: 'language') required NamedResource language,
    @JsonKey(name: 'version') required NamedResource version,
  }) = _FlavorTextEntry;

  factory FlavorTextEntry.fromJson(Map<String, dynamic> json) =>
      _$FlavorTextEntryFromJson(json);
}

@freezed
class Genus with _$Genus {
  const factory Genus({
    @JsonKey(name: 'genus') required String genus,
    @JsonKey(name: 'language') required NamedResource language,
  }) = _Genus;

  factory Genus.fromJson(Map<String, dynamic> json) => _$GenusFromJson(json);
}
