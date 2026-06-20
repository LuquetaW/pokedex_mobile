import 'package:pokedex/data/database/models/db_favorite.dart';

abstract class IPokeDatabase {
  Future<void> deleteDatabase();
  Future<void> saveFavorite(DBFavoritePokemon favorite);
  Future<bool> removeFavorite(int pokemonId);
  Future<List<DBFavoritePokemon>> getFavorites();
  Stream<List<DBFavoritePokemon>> streamFavorites();
}
