import 'package:flutter/material.dart';
import 'package:pokedex/data/database/models/db_favorite.dart';
import 'package:pokedex/data/models/models.dart';

typedef OnPokemonTap = void Function(int pokemonId);
typedef OnPokemonEntryTap = void Function(PokemonEntry entry);
typedef OnFavoriteTap = void Function(DBFavoritePokemon favorite);
typedef OnSearch = void Function(String searchString);

const Widget emptyWidget = SizedBox.shrink();

Widget addVerticalSpace(double amount) => SizedBox(height: amount);
Widget addHorizontalSpace(double amount) => SizedBox(width: amount);

enum Sorting {
  aToz(name: 'A → Z'),
  zToa(name: 'Z → A'),
  byId(name: 'Por #');

  const Sorting({required this.name});
  final String name;
}

String formatPokemonName(String name) {
  if (name.isEmpty) return name;
  return name
      .split('-')
      .map((part) => part.isEmpty ? '' : part[0].toUpperCase() + part.substring(1))
      .join(' ');
}

String formatPokemonId(int id) => '#${id.toString().padLeft(3, '0')}';

String officialArtworkUrl(int id) =>
    'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';

String smallSpriteUrl(int id) =>
    'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png';

int idFromUrl(String url) {
  final parts = url.split('/')..removeWhere((s) => s.isEmpty);
  return int.tryParse(parts.last) ?? 0;
}
