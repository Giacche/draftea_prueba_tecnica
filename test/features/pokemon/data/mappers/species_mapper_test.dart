import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/evolution_chain_dto.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_list_dto.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_species_dto.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/type_dto.dart';
import 'package:pokedex_app/features/pokemon/data/mappers/catalog_mapper.dart';
import 'package:pokedex_app/features/pokemon/data/mappers/species_mapper.dart';

import '../../../../helpers/pokemon_mocks.dart';

void main() {
  final speciesDto = PokemonSpeciesDto.fromJson(speciesJson);

  group('species', () {
    test('keeps en/es text, cleans line breaks and keeps the latest entry', () {
      final species = speciesDto.toEntity();

      expect(species.descriptions, {
        'en': 'When several of these gather.',
        'es': 'Cuando se juntan varios.',
      });
      expect(species.genera, {'en': 'Mouse Pokémon', 'es': 'Pokémon Ratón'});
      expect(species.isMythical, isTrue);
      expect(species.habitat, 'forest');
    });

    test('falls back to english for other languages', () {
      final species = speciesDto.toEntity();

      expect(species.description('fr'), 'When several of these gather.');
      expect(species.genus('es'), 'Pokémon Ratón');
    });

    test('parses the evolution chain id from the url', () {
      expect(speciesDto.evolutionChainId, 10);
    });

    test('round-trips through the cache codec', () {
      final chain = EvolutionChainDto.fromJson(evolutionChainJson).chain
          .toEntity();
      final species = speciesDto.toEntity(chain: chain);

      expect(SpeciesCodec.decode(SpeciesCodec.encode(species)), species);
    });
  });

  group('evolution chain', () {
    test('builds the tree with triggers', () {
      final root = EvolutionChainDto.fromJson(evolutionChainJson).chain
          .toEntity();

      expect(root.name, 'pichu');
      final pikachu = root.children.single;
      expect(pikachu.id, 25);
      expect(pikachu.minLevel, isNull);
      final raichu = pikachu.children.single;
      expect(raichu.item, 'thunder-stone');
      expect(raichu.hasEvolutions, isFalse);
    });
  });

  group('catalog', () {
    test('drops alternate forms and round-trips through the codec', () {
      final dto = PokemonListResponseDto.fromJson({
        'count': 3,
        'results': [
          ...listJson['results'] as List<dynamic>,
          {'name': 'pikachu-gmax', 'url': 'https://x/pokemon/10199/'},
        ],
      });

      final catalog = dto.toCatalog();

      expect(catalog.map((p) => p.id), [1, 2]);
      expect(CatalogCodec.decode(CatalogCodec.encode(catalog)), catalog);
    });

    test('type members ignore alternate forms', () {
      expect(TypeDto.fromJson(typeJson).toIds(), {25});
      expect(CatalogCodec.decodeIds(CatalogCodec.encodeIds({1, 25})), {1, 25});
    });
  });
}
