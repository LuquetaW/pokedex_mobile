import 'package:dio/dio.dart';

class PokemonRemoteSource {
  final Dio _dio;

  PokemonRemoteSource(this._dio);

  Future<Map<String, dynamic>> fetchPokemonList({
    int limit = 20,
    int offset = 0,
  }) async {
    final response = await _dio.get(
      'pokemon',
      queryParameters: {'limit': limit, 'offset': offset},
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> fetchPokemonDetail(dynamic idOrName) async {
    final response = await _dio.get('pokemon/$idOrName');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> fetchPokemonSpecies(dynamic idOrName) async {
    final response = await _dio.get('pokemon-species/$idOrName');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> fetchTypes() async {
    final response = await _dio.get(
      'type',
      queryParameters: {'limit': 30, 'offset': 0},
    );
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> fetchPokemonByType(dynamic typeNameOrId) async {
    final response = await _dio.get('type/$typeNameOrId');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> fetchAllPokemonNames() async {
    final response = await _dio.get(
      'pokemon',
      queryParameters: {'limit': 1302, 'offset': 0},
    );
    return response.data as Map<String, dynamic>;
  }
}
