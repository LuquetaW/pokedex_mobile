import 'package:cached_network_image/cached_network_image.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex/data/models/models.dart';
import 'package:pokedex/providers.dart';
import 'package:pokedex/ui/theme/theme.dart';
import 'package:pokedex/ui/widgets/horizontal_pokemon_list.dart';
import 'package:pokedex/utils/utils.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  List<PokemonEntry> _popular = [];
  List<PokemonEntry> _trending = [];
  List<PokemonEntry> _topRated = [];
  List<PokemonEntry> _latest = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final vm = await ref.read(pokeViewModelProvider.future);
    final results = await Future.wait([
      vm.getPopularPokemon(1),
      vm.getTrendingPokemon(1),
      vm.getTopRatedPokemon(1),
      vm.getLatestPokemon(1),
    ]);
    if (mounted) {
      setState(() {
        _popular  = results[0]?.results ?? [];
        _trending = results[1]?.results ?? [];
        _topRated = results[2]?.results ?? [];
        _latest   = results[3]?.results ?? [];
        _loading  = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: screenBackground,
      appBar: AppBar(
        title: Row(children: [
          const Icon(Icons.catching_pokemon, color: accentRed, size: 28),
          const SizedBox(width: 8),
          Text('Pokédex', style: heading1),
        ]),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: accentRed))
          : RefreshIndicator(
              color: accentRed,
              onRefresh: _loadData,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_popular.isNotEmpty) _buildSwiper(_popular.take(9).toList()),
                    HorizontalPokemonList(
                      title: '🔥 Clássicos de Kanto',
                      pokemonList: _popular,
                      onTap: (id) => context.push('/detail/$id'),
                    ),
                    HorizontalPokemonList(
                      title: '✨ Johto',
                      pokemonList: _trending,
                      onTap: (id) => context.push('/detail/$id'),
                    ),
                    HorizontalPokemonList(
                      title: '⭐ Lendas de Sinnoh',
                      pokemonList: _topRated,
                      onTap: (id) => context.push('/detail/$id'),
                    ),
                    HorizontalPokemonList(
                      title: '🆕 Gen IX — Novidades',
                      pokemonList: _latest,
                      onTap: (id) => context.push('/detail/$id'),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildSwiper(List<PokemonEntry> list) {
    return SizedBox(
      height: 220,
      child: Swiper(
        itemCount: list.length,
        autoplay: true,
        autoplayDelay: 3500,
        viewportFraction: 0.72,
        scale: 0.9,
        itemBuilder: (context, index) {
          final entry = list[index];
          final id = idFromUrl(entry.url);
          return GestureDetector(
            onTap: () => context.push('/detail/$id'),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [typeColor('fire').withOpacity(0.3), cardBackground],
                ),
                border: Border.all(color: borderColor),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(formatPokemonId(id),
                              style: caption.copyWith(color: accentYellow)),
                          const SizedBox(height: 6),
                          Text(formatPokemonName(entry.name),
                              style: heading1, maxLines: 2),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: accentRed.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: accentRed, width: 1),
                            ),
                            child: Text('Ver detalhes',
                                style: caption.copyWith(color: accentRed)),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Hero(
                      tag: 'pokemon-$id',
                      child: CachedNetworkImage(
                        imageUrl: officialArtworkUrl(id),
                        fit: BoxFit.contain,
                        placeholder: (_, __) => const SizedBox.shrink(),
                        errorWidget: (_, __, ___) => const Icon(
                            Icons.catching_pokemon,
                            color: accentRed,
                            size: 60),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
