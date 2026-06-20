import 'package:pokedex/data/database/models/db_favorite.dart';
import 'package:pokedex/data/models/models.dart';
import 'package:pokedex/data/repositories/pokemon_repository.dart';

class PokeViewModel {
  final PokemonRepository repository;

  List<NamedResource> allTypes = [];
  List<PokemonEntry> featuredPokemon = [];

  PokeViewModel({required this.repository});

  Future<void> setup() async {
    await Future.wait([_loadTypes(), _loadFeatured()]);
  }

  Future<void> _loadTypes() async {
    final result = await repository.getTypes();
    if (result != null) {
      allTypes = result.results
          .where((t) => t.name != 'unknown' && t.name != 'shadow')
          .toList();
    }
  }

  Future<void> _loadFeatured() async {
    final result = await repository.getPokemonList(limit: 9, offset: 0);
    if (result != null) featuredPokemon = result.results;
  }

  Future<PokemonListResponse?> getPopularPokemon(int page) =>
      repository.getPokemonList(limit: 20, offset: (page - 1) * 20);

  Future<PokemonListResponse?> getTrendingPokemon(int page) =>
      repository.getPokemonList(limit: 20, offset: 151 + (page - 1) * 20);

  Future<PokemonListResponse?> getTopRatedPokemon(int page) =>
      repository.getPokemonList(limit: 20, offset: 479 + (page - 1) * 20);

  Future<PokemonListResponse?> getLatestPokemon(int page) =>
      repository.getPokemonList(limit: 20, offset: 906 + (page - 1) * 20);

  Future<PokemonDetail?> getPokemonDetail(int id) =>
      repository.getPokemonDetail(id);

  Future<PokemonSpecies?> getPokemonSpecies(int id) =>
      repository.getPokemonSpecies(id);

  Future<List<PokemonEntry>> getPokemonByType(String typeName) =>
      repository.getPokemonByType(typeName);

  Future<List<PokemonEntry>> searchPokemon(String query) =>
      repository.searchPokemon(query);

  Future<void> saveFavorite(PokemonDetail detail) =>
      repository.saveFavorite(detail);

  Future<bool> removeFavorite(int pokemonId) =>
      repository.removeFavorite(pokemonId);

  Future<List<DBFavoritePokemon>> getFavorites() =>
      repository.getFavorites();

  Stream<List<DBFavoritePokemon>> streamFavorites() =>
      repository.streamFavorites();
}
