import 'package:lumberdash/lumberdash.dart';
import 'package:pokedex/data/database/models/db_favorite.dart';
import 'package:pokedex/data/models/models.dart';
import 'package:pokedex/data/sources/pokemon_local_source.dart';
import 'package:pokedex/data/sources/pokemon_remote_source.dart';

class PokemonRepository {
  final PokemonRemoteSource _remote;
  final PokemonLocalSource _local;

  PokemonRepository({
    required PokemonRemoteSource remote,
    required PokemonLocalSource local,
  })  : _remote = remote,
        _local = local;

  Future<PokemonListResponse?> getPokemonList({
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final json = await _remote.fetchPokemonList(limit: limit, offset: offset);
      return PokemonListResponse.fromJson(json);
    } catch (e) {
      logError('getPokemonList: $e');
      return null;
    }
  }

  Future<PokemonDetail?> getPokemonDetail(dynamic idOrName) async {
    try {
      final json = await _remote.fetchPokemonDetail(idOrName);
      return PokemonDetail.fromJson(json);
    } catch (e) {
      logError('getPokemonDetail: $e');
      return null;
    }
  }

  Future<PokemonSpecies?> getPokemonSpecies(dynamic idOrName) async {
    try {
      final json = await _remote.fetchPokemonSpecies(idOrName);
      return PokemonSpecies.fromJson(json);
    } catch (e) {
      logError('getPokemonSpecies: $e');
      return null;
    }
  }

  Future<TypeListResponse?> getTypes() async {
    try {
      final json = await _remote.fetchTypes();
      return TypeListResponse.fromJson(json);
    } catch (e) {
      logError('getTypes: $e');
      return null;
    }
  }

  Future<List<PokemonEntry>> getPokemonByType(String typeName) async {
    try {
      final json = await _remote.fetchPokemonByType(typeName);
      final detail = TypeDetail.fromJson(json);
      return detail.pokemon.map((s) => s.pokemon).toList();
    } catch (e) {
      logError('getPokemonByType: $e');
      return [];
    }
  }

  Future<List<PokemonEntry>> searchPokemon(String query) async {
    if (query.trim().isEmpty) return [];
    try {
      final json = await _remote.fetchAllPokemonNames();
      final list = PokemonListResponse.fromJson(json);
      final lower = query.toLowerCase();
      return list.results
          .where((e) => e.name.contains(lower))
          .take(40)
          .toList();
    } catch (e) {
      logError('searchPokemon: $e');
      return [];
    }
  }

  Future<void> saveFavorite(PokemonDetail detail) async {
    final types = detail.types.map((t) => t.type.name).join(',');
    final sprite =
        detail.sprites.other?['official-artwork']?['front_default'] as String?
        ?? detail.sprites.frontDefault
        ?? '';

    await _local.saveFavorite(DBFavoritePokemon(
      id: 0,
      pokemonId: detail.id,
      name: detail.name,
      spriteUrl: sprite,
      types: types,
      weight: detail.weight / 10.0,
      height: detail.height / 10.0,
      savedAt: DateTime.now(),
    ));
  }

  Future<bool> removeFavorite(int pokemonId) =>
      _local.removeFavorite(pokemonId);

  Future<List<DBFavoritePokemon>> getFavorites() => _local.getFavorites();

  Stream<List<DBFavoritePokemon>> streamFavorites() =>
      _local.streamFavorites();
}
