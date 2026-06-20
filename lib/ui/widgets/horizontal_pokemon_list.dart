import 'package:flutter/material.dart';
import 'package:pokedex/data/models/models.dart';
import 'package:pokedex/ui/theme/theme.dart';
import 'package:pokedex/ui/widgets/pokemon_card.dart';
import 'package:pokedex/utils/utils.dart';

class HorizontalPokemonList extends StatelessWidget {
  final String title;
  final List<PokemonEntry> pokemonList;
  final OnPokemonTap onTap;

  const HorizontalPokemonList({
    super.key,
    required this.title,
    required this.pokemonList,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
          child: Text(title, style: heading2),
        ),
        SizedBox(
          height: 190,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: pokemonList.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final entry = pokemonList[index];
              final id = idFromUrl(entry.url);
              return PokemonCard(
                pokemon: entry,
                width: 130,
                onTap: () => onTap(id),
              );
            },
          ),
        ),
      ],
    );
  }
}
