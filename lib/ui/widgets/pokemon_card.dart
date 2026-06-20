import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pokedex/data/models/models.dart';
import 'package:pokedex/ui/theme/theme.dart';
import 'package:pokedex/utils/utils.dart';

class PokemonCard extends StatelessWidget {
  final PokemonEntry pokemon;
  final VoidCallback? onTap;
  final double? width;

  const PokemonCard({
    super.key,
    required this.pokemon,
    this.onTap,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final id = idFromUrl(pokemon.url);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: AspectRatio(
                aspectRatio: 1,
                child: Hero(
                  tag: 'pokemon-$id',
                  child: CachedNetworkImage(
                    imageUrl: officialArtworkUrl(id),
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      color: searchBarBg,
                      child: const Center(
                        child: CircularProgressIndicator(color: accentRed, strokeWidth: 2),
                      ),
                    ),
                    errorWidget: (_, __, ___) => Container(
                      color: searchBarBg,
                      child: const Icon(Icons.catching_pokemon, color: accentRed, size: 48),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(formatPokemonId(id), style: caption.copyWith(color: accentYellow)),
                  const SizedBox(height: 2),
                  AutoSizeText(
                    formatPokemonName(pokemon.name),
                    style: body2Bold,
                    maxLines: 1,
                    minFontSize: 10,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
