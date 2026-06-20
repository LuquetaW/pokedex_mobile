import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex/data/models/pokemon_list_response.dart';
import 'package:pokedex/data/models/pokemon_detail.dart';
import 'package:pokedex/utils/utils.dart';

void main() {
  // Teste 1 — conversão de JSON para PokemonListResponse
  group('PokemonListResponse.fromJson', () {
    test('converte JSON corretamente', () {
      final json = {
        'count': 1302,
        'next': 'https://pokeapi.co/api/v2/pokemon?offset=20&limit=20',
        'previous': null,
        'results': [
          {'name': 'bulbasaur', 'url': 'https://pokeapi.co/api/v2/pokemon/1/'},
          {'name': 'ivysaur',   'url': 'https://pokeapi.co/api/v2/pokemon/2/'},
        ],
      };

      final response = PokemonListResponse.fromJson(json);

      expect(response.count, equals(1302));
      expect(response.results.length, equals(2));
      expect(response.results.first.name, equals('bulbasaur'));
      expect(response.next, isNotNull);
      expect(response.previous, isNull);
    });

    test('lida com lista vazia de resultados', () {
      final json = {
        'count': 0,
        'next': null,
        'previous': null,
        'results': <Map<String, dynamic>>[],
      };
      final response = PokemonListResponse.fromJson(json);
      expect(response.results, isEmpty);
    });
  });

  // Teste 2 — extração de ID a partir da URL
  group('idFromUrl', () {
    test('extrai o id numérico corretamente', () {
      expect(idFromUrl('https://pokeapi.co/api/v2/pokemon/25/'),   equals(25));
      expect(idFromUrl('https://pokeapi.co/api/v2/pokemon/1/'),    equals(1));
      expect(idFromUrl('https://pokeapi.co/api/v2/pokemon/1302/'), equals(1302));
    });

    test('retorna 0 para URL sem segmento numérico', () {
      expect(idFromUrl('https://pokeapi.co/api/v2/pokemon/'), equals(0));
    });

    test('funciona para URLs de tipos também', () {
      expect(idFromUrl('https://pokeapi.co/api/v2/type/10/'), equals(10));
    });
  });

  // Teste 3 — formatação do nome do Pokémon
  group('formatPokemonName', () {
    test('capitaliza a primeira letra', () {
      expect(formatPokemonName('bulbasaur'), equals('Bulbasaur'));
      expect(formatPokemonName('pikachu'),   equals('Pikachu'));
    });

    test('substitui hífens por espaços e capitaliza cada parte', () {
      expect(formatPokemonName('mr-mime'),   equals('Mr Mime'));
      expect(formatPokemonName('ho-oh'),     equals('Ho Oh'));
      expect(formatPokemonName('tapu-koko'), equals('Tapu Koko'));
    });

    test('retorna string vazia quando o nome é vazio', () {
      expect(formatPokemonName(''), equals(''));
    });
  });

  // Teste 4 — formatação do número nacional (#001, #025…)
  group('formatPokemonId', () {
    test('adiciona zeros à esquerda corretamente', () {
      expect(formatPokemonId(1),    equals('#001'));
      expect(formatPokemonId(25),   equals('#025'));
      expect(formatPokemonId(150),  equals('#150'));
      expect(formatPokemonId(1000), equals('#1000'));
    });
  });

  // Teste 5 — conversão de JSON para PokemonDetail (campos principais)
  group('PokemonDetail.fromJson', () {
    test('converte os campos principais corretamente', () {
      final json = {
        'id': 25,
        'name': 'pikachu',
        'base_experience': 112,
        'height': 4,
        'weight': 60,
        'order': 35,
        'types': [
          {
            'slot': 1,
            'type': {'name': 'electric', 'url': 'https://pokeapi.co/api/v2/type/13/'},
          }
        ],
        'stats': [
          {
            'base_stat': 35,
            'effort': 0,
            'stat': {'name': 'hp', 'url': 'https://pokeapi.co/api/v2/stat/1/'},
          }
        ],
        'abilities': [
          {
            'is_hidden': false,
            'slot': 1,
            'ability': {
              'name': 'static',
              'url': 'https://pokeapi.co/api/v2/ability/9/'
            },
          }
        ],
        'sprites': {
          'front_default': 'https://sprites.example.com/25.png',
          'front_shiny': null,
          'other': null,
        },
        'moves': [
          {
            'move': {
              'name': 'thunder-shock',
              'url': 'https://pokeapi.co/api/v2/move/84/'
            }
          }
        ],
      };

      final detail = PokemonDetail.fromJson(json);

      expect(detail.id,   equals(25));
      expect(detail.name, equals('pikachu'));
      expect(detail.height, equals(4));
      expect(detail.weight, equals(60));
      expect(detail.types.first.type.name, equals('electric'));
      expect(detail.stats.first.baseStat,  equals(35));
      expect(detail.abilities.first.ability.name, equals('static'));
      expect(detail.moves.first.move.name, equals('thunder-shock'));
    });
  });
}
