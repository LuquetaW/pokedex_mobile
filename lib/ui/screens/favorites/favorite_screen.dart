import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex/data/database/models/db_favorite.dart';
import 'package:pokedex/providers.dart';
import 'package:pokedex/ui/theme/theme.dart';
import 'package:pokedex/ui/widgets/type_chip.dart';
import 'package:pokedex/utils/utils.dart';

class FavoriteScreen extends ConsumerStatefulWidget {
  const FavoriteScreen({super.key});

  @override
  ConsumerState<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends ConsumerState<FavoriteScreen> {
  Sorting _sorting = Sorting.byId;

  @override
  void initState() {
    super.initState();
    _loadSortingPreference();
  }

  Future<void> _loadSortingPreference() async {
    final prefs = await ref.read(appPreferencesProvider.future);
    final saved = prefs.favoriteSorting;
    final match = Sorting.values.firstWhere(
      (s) => s.name == saved,
      orElse: () => Sorting.byId,
    );
    if (mounted) setState(() => _sorting = match);
  }

  Future<void> _setSorting(Sorting s) async {
    setState(() => _sorting = s);
    final prefs = await ref.read(appPreferencesProvider.future);
    await prefs.setFavoriteSorting(s.name);
  }

  Future<void> _removeFavorite(int pokemonId) async {
    final vm = await ref.read(pokeViewModelProvider.future);
    await vm.removeFavorite(pokemonId);
  }

  List<DBFavoritePokemon> _sorted(List<DBFavoritePokemon> list) {
    final copy = [...list];
    switch (_sorting) {
      case Sorting.aToz:
        copy.sort((a, b) => a.name.compareTo(b.name));
      case Sorting.zToa:
        copy.sort((a, b) => b.name.compareTo(a.name));
      case Sorting.byId:
        copy.sort((a, b) => a.pokemonId.compareTo(b.pokemonId));
    }
    return copy;
  }

  @override
  Widget build(BuildContext context) {
    final vmAsync = ref.watch(pokeViewModelProvider);

    return Scaffold(
      backgroundColor: screenBackground,
      appBar: AppBar(
        title: Text('Favoritos', style: heading1),
        actions: [
          PopupMenuButton<Sorting>(
            icon: const Icon(Icons.sort, color: textPrimary),
            color: cardBackground,
            onSelected: _setSorting,
            itemBuilder: (_) => Sorting.values
                .map((s) => PopupMenuItem(
                      value: s,
                      child: Text(s.name,
                          style: body2.copyWith(
                              color: _sorting == s ? accentYellow : textPrimary)),
                    ))
                .toList(),
          ),
        ],
      ),
      body: vmAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(color: accentRed)),
        error: (e, _) => Center(child: Text('Erro: $e', style: body1)),
        data: (vm) => StreamBuilder<List<DBFavoritePokemon>>(
          stream: vm.streamFavorites(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator(color: accentRed));
            }
            final raw = snapshot.data ?? [];
            if (raw.isEmpty) return _buildEmpty();
            final favorites = _sorted(raw);
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: favorites.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) => _buildCard(favorites[i]),
            );
          },
        ),
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.favorite_border, color: textSecondary, size: 72),
          const SizedBox(height: 16),
          Text('Nenhum favorito ainda', style: heading2),
          const SizedBox(height: 8),
          Text('Abra um Pokémon e toque em ♥ para salvá-lo aqui.',
              style: body2.copyWith(color: textSecondary),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildCard(DBFavoritePokemon fav) {
    final types = fav.types.split(',').where((t) => t.isNotEmpty).toList();
    return GestureDetector(
      onTap: () => context.push('/detail/${fav.pokemonId}'),
      child: Container(
        decoration: BoxDecoration(
          color: cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor),
        ),
        child: Row(
          children: [
            Hero(
              tag: 'pokemon-${fav.pokemonId}',
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.horizontal(left: Radius.circular(16)),
                child: CachedNetworkImage(
                  imageUrl: fav.spriteUrl.isNotEmpty
                      ? fav.spriteUrl
                      : officialArtworkUrl(fav.pokemonId),
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(
                      width: 100,
                      height: 100,
                      color: searchBarBg,
                      child: const Center(
                          child: CircularProgressIndicator(
                              color: accentRed, strokeWidth: 2))),
                  errorWidget: (_, __, ___) => Container(
                      width: 100,
                      height: 100,
                      color: searchBarBg,
                      child: const Icon(Icons.catching_pokemon, color: accentRed)),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(formatPokemonId(fav.pokemonId),
                        style: caption.copyWith(color: accentYellow)),
                    const SizedBox(height: 3),
                    Text(formatPokemonName(fav.name), style: body1Bold),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      children: types.map((t) => TypeChip(typeName: t)).toList(),
                    ),
                    const SizedBox(height: 6),
                    Text('${fav.height} m  •  ${fav.weight} kg', style: caption),
                  ],
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.favorite, color: accentRed),
              onPressed: () => _removeFavorite(fav.pokemonId),
              tooltip: 'Remover dos favoritos',
            ),
          ],
        ),
      ),
    );
  }
}
