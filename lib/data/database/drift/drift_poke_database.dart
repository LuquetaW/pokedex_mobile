import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pokedex/data/database/database_interface.dart';
import 'package:pokedex/data/database/models/db_favorite.dart';

part 'drift_poke_database.g.dart';

class FavoritePokemonTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get pokemonId => integer().unique()();
  TextColumn get name => text()();
  TextColumn get spriteUrl => text()();
  TextColumn get types => text()();
  RealColumn get weight => real()();
  RealColumn get height => real()();
  DateTimeColumn get savedAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(tables: [FavoritePokemonTable])
class DriftPokeDatabase extends _$DriftPokeDatabase implements IPokeDatabase {
  DriftPokeDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  Future<void> deleteDatabase() async {
    await delete(favoritePokemonTable).go();
  }

  @override
  Future<void> saveFavorite(DBFavoritePokemon favorite) async {
    await into(favoritePokemonTable).insertOnConflictUpdate(
      FavoritePokemonTableCompanion.insert(
        pokemonId: favorite.pokemonId,
        name: favorite.name,
        spriteUrl: favorite.spriteUrl,
        types: favorite.types,
        weight: favorite.weight,
        height: favorite.height,
      ),
    );
  }

  @override
  Future<bool> removeFavorite(int pokemonId) async {
    final count = await (delete(favoritePokemonTable)
          ..where((t) => t.pokemonId.equals(pokemonId)))
        .go();
    return count > 0;
  }

  @override
  Future<List<DBFavoritePokemon>> getFavorites() async {
    final rows = await select(favoritePokemonTable).get();
    return rows.map(_toModel).toList();
  }

  @override
  Stream<List<DBFavoritePokemon>> streamFavorites() {
    return select(favoritePokemonTable)
        .watch()
        .map((rows) => rows.map(_toModel).toList());
  }

  DBFavoritePokemon _toModel(FavoritePokemonTableData row) {
    return DBFavoritePokemon(
      id: row.id,
      pokemonId: row.pokemonId,
      name: row.name,
      spriteUrl: row.spriteUrl,
      types: row.types,
      weight: row.weight,
      height: row.height,
      savedAt: row.savedAt,
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'pokedex.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
