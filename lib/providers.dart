import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pokedex/data/database/database_interface.dart';
import 'package:pokedex/data/database/drift/drift_poke_database.dart';
import 'package:pokedex/data/preferences/app_preferences.dart';
import 'package:pokedex/data/repositories/pokemon_repository.dart';
import 'package:pokedex/data/sources/pokemon_local_source.dart';
import 'package:pokedex/data/sources/pokemon_remote_source.dart';
import 'package:pokedex/ui/pokemon_viewmodel.dart';

final dioProvider = Provider<Dio>((ref) {
  return Dio(BaseOptions(
    baseUrl: 'https://pokeapi.co/api/v2/',
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 5),
  ));
});

final databaseProvider = Provider<IPokeDatabase>((ref) {
  return DriftPokeDatabase();
});

final sharedPrefsProvider = FutureProvider<SharedPreferences>((ref) async {
  return SharedPreferences.getInstance();
});

final appPreferencesProvider = FutureProvider<AppPreferences>((ref) async {
  final prefs = await ref.read(sharedPrefsProvider.future);
  return AppPreferences(prefs);
});

final remoteSourceProvider = Provider<PokemonRemoteSource>((ref) {
  return PokemonRemoteSource(ref.read(dioProvider));
});

final localSourceProvider = Provider<PokemonLocalSource>((ref) {
  return PokemonLocalSource(ref.read(databaseProvider));
});

final pokemonRepositoryProvider = Provider<PokemonRepository>((ref) {
  return PokemonRepository(
    remote: ref.read(remoteSourceProvider),
    local: ref.read(localSourceProvider),
  );
});

final pokeViewModelProvider = FutureProvider<PokeViewModel>((ref) async {
  final vm = PokeViewModel(repository: ref.read(pokemonRepositoryProvider));
  await vm.setup();
  return vm;
});
