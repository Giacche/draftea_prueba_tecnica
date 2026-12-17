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

const speciesJson = <String, dynamic>{
  'is_legendary': false,
  'is_mythical': true,
  'habitat': {'name': 'forest'},
  'evolution_chain': {'url': 'https://pokeapi.co/api/v2/evolution-chain/10/'},
  'flavor_text_entries': [
    {
      'flavor_text': 'Old\nentry',
      'language': {'name': 'en'},
    },
    {
      'flavor_text': 'When several\fof these gather.',
      'language': {'name': 'en'},
    },
    {
      'flavor_text': 'Cuando se juntan\nvarios.',
      'language': {'name': 'es'},
    },
    {
      'flavor_text': 'Quand plusieurs',
      'language': {'name': 'fr'},
    },
  ],
  'genera': [
    {
      'genus': 'Mouse Pokémon',
      'language': {'name': 'en'},
    },
    {
      'genus': 'Pokémon Ratón',
      'language': {'name': 'es'},
    },
    {
      'genus': 'Pokémon Souris',
      'language': {'name': 'fr'},
    },
  ],
};

const evolutionChainJson = <String, dynamic>{
  'chain': {
    'species': {
      'name': 'pichu',
      'url': 'https://pokeapi.co/api/v2/pokemon-species/172/',
    },
    'evolution_details': <dynamic>[],
    'evolves_to': [
      {
        'species': {
          'name': 'pikachu',
          'url': 'https://pokeapi.co/api/v2/pokemon-species/25/',
        },
        'evolution_details': [
          {
            'min_level': null,
            'item': null,
            'trigger': {'name': 'level-up'},
          },
        ],
        'evolves_to': [
          {
            'species': {
              'name': 'raichu',
              'url': 'https://pokeapi.co/api/v2/pokemon-species/26/',
            },
            'evolution_details': [
              {
                'min_level': null,
                'item': {'name': 'thunder-stone'},
              },
            ],
            'evolves_to': <dynamic>[],
          },
        ],
      },
    ],
  },
};

const typeJson = <String, dynamic>{
  'pokemon': [
    {
      'pokemon': {
        'name': 'pikachu',
        'url': 'https://pokeapi.co/api/v2/pokemon/25/',
      },
    },
    {
      'pokemon': {
        'name': 'pikachu-gmax',
        'url': 'https://pokeapi.co/api/v2/pokemon/10199/',
      },
    },
  ],
};
