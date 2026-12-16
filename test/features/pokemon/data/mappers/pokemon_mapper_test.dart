import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/core/error/exceptions.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_detail_dto.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_list_dto.dart';
import 'package:pokedex_app/features/pokemon/data/mappers/pokemon_mapper.dart';

import '../../../../helpers/pokemon_mocks.dart';

void main() {
  group('pokemonIdFromUrl', () {
    test('extracts the id with trailing slash', () {
      expect(pokemonIdFromUrl('https://pokeapi.co/api/v2/pokemon/25/'), 25);
    });

    test('extracts the id without trailing slash', () {
      expect(pokemonIdFromUrl('https://pokeapi.co/api/v2/pokemon/7'), 7);
    });

    test('throws ParsingException for a non numeric id', () {
      expect(
        () => pokemonIdFromUrl('https://pokeapi.co/api/v2/pokemon/abc/'),
        throwsA(isA<ParsingException>()),
      );
    });
  });

  group('PokemonListResponseDto', () {
    test('parses json and maps items building the sprite url', () {
      final dto = PokemonListResponseDto.fromJson(listJson);

      expect(dto.count, 1302);
      expect(dto.next, isNotNull);

      final items = dto.results.map((e) => e.toEntity()).toList();
      expect(items.first.id, 1);
      expect(items.first.name, 'bulbasaur');
      expect(items.first.imageUrl, spriteUrlFor(1));
    });

    test('round trips through json', () {
      final dto = PokemonListResponseDto.fromJson(listJson);
      expect(PokemonListResponseDto.fromJson(dto.toJson()), dto);
    });
  });

  group('PokemonDetailDto', () {
    test('maps every field and prefers the official artwork', () {
      final detail = PokemonDetailDto.fromJson(detailJson).toEntity();

      expect(detail.id, 25);
      expect(detail.imageUrl, 'https://img.test/art.png');
      expect(detail.heightMeters, 0.4);
      expect(detail.weightKg, 6);
      expect(detail.types, ['electric']);
      expect(detail.stats.single.name, 'hp');
      expect(detail.stats.single.value, 35);
      expect(detail.abilities, ['static']);
    });

    test('falls back to front_default and then to the built url', () {
      final noArtwork = {
        ...detailJson,
        'sprites': {'front_default': 'https://img.test/front.png'},
      };
      expect(
        PokemonDetailDto.fromJson(noArtwork).toEntity().imageUrl,
        'https://img.test/front.png',
      );

      final noSprites = {...detailJson, 'sprites': <String, dynamic>{}};
      expect(
        PokemonDetailDto.fromJson(noSprites).toEntity().imageUrl,
        spriteUrlFor(25),
      );
    });

    test('round trips through json', () {
      final dto = PokemonDetailDto.fromJson(detailJson);
      expect(PokemonDetailDto.fromJson(dto.toJson()), dto);
    });
  });
}
