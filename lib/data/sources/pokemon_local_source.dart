import 'package:pokedex/data/database/database_interface.dart';
import 'package:pokedex/data/database/models/db_favorite.dart';

class PokemonLocalSource {
  final IPokeDatabase _db;

  PokemonLocalSource(this._db);

  Future<void> saveFavorite(DBFavoritePokemon favorite) =>
      _db.saveFavorite(favorite);

  Future<bool> removeFavorite(int pokemonId) =>
      _db.removeFavorite(pokemonId);

  Future<List<DBFavoritePokemon>> getFavorites() => _db.getFavorites();

  Stream<List<DBFavoritePokemon>> streamFavorites() => _db.streamFavorites();

  Future<void> clearAll() => _db.deleteDatabase();
}
