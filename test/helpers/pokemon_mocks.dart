import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_page.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';

const pikachuSummary = PokemonSummary(
  id: 25,
  name: 'pikachu',
  imageUrl: 'https://img.test/25.png',
);

const bulbasaurSummary = PokemonSummary(
  id: 1,
  name: 'bulbasaur',
  imageUrl: 'https://img.test/1.png',
);

const pikachuDetail = PokemonDetail(
  id: 25,
  name: 'pikachu',
  imageUrl: 'https://img.test/25.png',
  heightDm: 4,
  weightHg: 60,
  types: ['electric'],
  stats: [
    PokemonStat(name: 'hp', value: 35),
    PokemonStat(name: 'attack', value: 55),
  ],
  abilities: ['static', 'lightning-rod'],
);

List<PokemonSummary> summaries(int from, int count) => [
      for (var i = 0; i < count; i++)
        PokemonSummary(
          id: from + i,
          name: 'pokemon-${from + i}',
          imageUrl: 'https://img.test/${from + i}.png',
        ),
    ];

PokemonPage pageOf(List<PokemonSummary> items, {bool hasMore = true}) =>
    PokemonPage(items: items, hasMore: hasMore, totalCount: 1000);

const listJson = <String, dynamic>{
  'count': 1302,
  'next': 'https://pokeapi.co/api/v2/pokemon?offset=2&limit=2',
  'previous': null,
  'results': [
    {'name': 'bulbasaur', 'url': 'https://pokeapi.co/api/v2/pokemon/1/'},
    {'name': 'ivysaur', 'url': 'https://pokeapi.co/api/v2/pokemon/2/'},
  ],
};

const detailJson = <String, dynamic>{
  'id': 25,
  'name': 'pikachu',
  'height': 4,
  'weight': 60,
  'types': [
    {
      'slot': 1,
      'type': {'name': 'electric', 'url': 'x'},
    },
  ],
  'stats': [
    {
      'base_stat': 35,
      'effort': 0,
      'stat': {'name': 'hp', 'url': 'x'},
    },
  ],
  'abilities': [
    {
      'is_hidden': false,
      'slot': 1,
      'ability': {'name': 'static', 'url': 'x'},
    },
  ],
  'sprites': {
    'front_default': 'https://img.test/front.png',
    'other': {
      'official-artwork': {'front_default': 'https://img.test/art.png'},
    },
  },
};
