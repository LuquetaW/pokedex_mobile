import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokedex/data/models/models.dart';
import 'package:pokedex/providers.dart';
import 'package:pokedex/ui/theme/theme.dart';
import 'package:pokedex/ui/widgets/stat_bar.dart';
import 'package:pokedex/ui/widgets/type_chip.dart';
import 'package:pokedex/utils/utils.dart';

class PokemonDetailScreen extends ConsumerStatefulWidget {
  final int pokemonId;
  const PokemonDetailScreen({super.key, required this.pokemonId});

  @override
  ConsumerState<PokemonDetailScreen> createState() => _PokemonDetailScreenState();
}

class _PokemonDetailScreenState extends ConsumerState<PokemonDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  PokemonDetail? _detail;
  PokemonSpecies? _species;
  bool _loading = true;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadData();
  }

  Future<void> _loadData() async {
    final vm = await ref.read(pokeViewModelProvider.future);
    final results = await Future.wait([
      vm.getPokemonDetail(widget.pokemonId),
      vm.getPokemonSpecies(widget.pokemonId),
      vm.getFavorites(),
    ]);
    if (mounted) {
      final favs = results[2] as List;
      setState(() {
        _detail     = results[0] as PokemonDetail?;
        _species    = results[1] as PokemonSpecies?;
        _isFavorite = favs.any((f) => f.pokemonId == widget.pokemonId);
        _loading    = false;
      });
    }
  }

  Future<void> _toggleFavorite() async {
    final d = _detail;
    if (d == null) return;
    final vm = await ref.read(pokeViewModelProvider.future);
    if (_isFavorite) {
      await vm.removeFavorite(d.id);
    } else {
      await vm.saveFavorite(d);
    }
    setState(() => _isFavorite = !_isFavorite);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        backgroundColor: screenBackground,
        body: Center(child: CircularProgressIndicator(color: accentRed)),
      );
    }
    if (_detail == null) {
      return Scaffold(
        backgroundColor: screenBackground,
        appBar: AppBar(),
        body: Center(child: Text('Pokémon não encontrado', style: body1)),
      );
    }

    final d = _detail!;
    final primaryType = d.types.isNotEmpty ? d.types.first.type.name : 'normal';
    final bgColor = typeColor(primaryType).withOpacity(0.15);

    return Scaffold(
      backgroundColor: screenBackground,
      body: NestedScrollView(
        headerSliverBuilder: (context, _) => [_buildAppBar(d, bgColor)],
        body: Column(
          children: [
            TabBar(
              controller: _tabController,
              indicatorColor: accentYellow,
              labelColor: accentYellow,
              unselectedLabelColor: textSecondary,
              tabs: const [
                Tab(text: 'Sobre'),
                Tab(text: 'Status'),
                Tab(text: 'Golpes'),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildAboutTab(d),
                  _buildStatsTab(d),
                  _buildMovesTab(d),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  SliverAppBar _buildAppBar(PokemonDetail d, Color bgColor) {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      backgroundColor: screenBackground,
      actions: [
        IconButton(
          icon: Icon(
            _isFavorite ? Icons.favorite : Icons.favorite_border,
            color: _isFavorite ? accentRed : textPrimary,
          ),
          onPressed: _toggleFavorite,
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [bgColor, screenBackground],
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                right: -30,
                top: 10,
                child: Opacity(
                  opacity: 0.06,
                  child: const Icon(Icons.catching_pokemon,
                      size: 240, color: Colors.white),
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 56),
                  Hero(
                    tag: 'pokemon-${d.id}',
                    child: CachedNetworkImage(
                      imageUrl: officialArtworkUrl(d.id),
                      height: 180,
                      fit: BoxFit.contain,
                      placeholder: (_, __) => const SizedBox(
                          height: 180,
                          child: Center(
                              child: CircularProgressIndicator(color: accentRed))),
                      errorWidget: (_, __, ___) => const Icon(
                          Icons.catching_pokemon,
                          size: 120,
                          color: accentRed),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        title: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(formatPokemonId(d.id),
                style: caption.copyWith(color: accentYellow)),
            Text(formatPokemonName(d.name), style: heading2),
          ],
        ),
        titlePadding: const EdgeInsets.only(left: 16, bottom: 14),
      ),
    );
  }

  Widget _buildAboutTab(PokemonDetail d) {
    final flavorText = _species?.flavorTextEntries
        .firstWhere((e) => e.language.name == 'en',
            orElse: () => _species!.flavorTextEntries.first)
        .flavorText
        .replaceAll('\n', ' ')
        .replaceAll('\f', ' ');

    final genus = _species?.genera
        .firstWhere((g) => g.language.name == 'en',
            orElse: () => _species!.genera.first)
        .genus;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            children: d.types
                .map((t) => TypeChip(typeName: t.type.name, fontSize: 14))
                .toList(),
          ),
          const SizedBox(height: 16),
          if (flavorText != null) ...[
            Text(flavorText,
                style: body2.copyWith(
                    color: textSecondary, fontStyle: FontStyle.italic)),
            const SizedBox(height: 16),
          ],
          _infoRow('Categoria', genus ?? '—'),
          _infoRow('Altura', '${d.height / 10.0} m'),
          _infoRow('Peso', '${d.weight / 10.0} kg'),
          _infoRow(
            'Habilidades',
            d.abilities
                .map((a) =>
                    formatPokemonName(a.ability.name) +
                    (a.isHidden ? ' (oculta)' : ''))
                .join(', '),
          ),
          if (_species != null) ...[
            _infoRow('Geração', formatPokemonName(_species!.generation.name)),
            _infoRow('Lendário', _species!.isLegendary ? 'Sim ⭐' : 'Não'),
            _infoRow('Mítico', _species!.isMythical ? 'Sim ✨' : 'Não'),
            _infoRow('Taxa de captura', _species!.captureRate.toString()),
          ],
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 110, child: Text(label, style: caption)),
          Expanded(child: Text(value, style: body2Bold)),
        ],
      ),
    );
  }

  Widget _buildStatsTab(PokemonDetail d) {
    final total = d.stats.fold<int>(0, (sum, s) => sum + s.baseStat);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...d.stats.map((s) => StatBar(
                label: s.stat.name,
                value: s.baseStat,
                color: statColor(s.baseStat),
              )),
          const Divider(color: borderColor, height: 24),
          StatBar(label: 'total', value: total, maxValue: 720, color: accentYellow),
        ],
      ),
    );
  }

  Widget _buildMovesTab(PokemonDetail d) {
    final moves = d.moves.take(60).toList();
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        mainAxisExtent: 44,
      ),
      itemCount: moves.length,
      itemBuilder: (_, i) {
        final move = moves[i];
        return Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: cardBackground,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: borderColor),
          ),
          child: Text(
            formatPokemonName(move.move.name),
            style: body2,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        );
      },
    );
  }
}
