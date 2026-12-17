import 'dart:convert';

import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_list_dto.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/type_dto.dart';
import 'package:pokedex_app/features/pokemon/data/mappers/pokemon_mapper.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';

/// Ids from this number up are alternate forms (Mega, Gigantamax, ...) that
/// have no species page of their own.
const _firstFormId = 10000;

extension CatalogMapper on PokemonListResponseDto {
  List<PokemonSummary> toCatalog() {
    return [
      for (final item in results)
        if (pokemonIdFromUrl(item.url) < _firstFormId) item.toEntity(),
    ];
  }
}

extension TypeDtoMapper on TypeDto {
  Set<int> toIds() {
    return {
      for (final p in pokemon)
        if (pokemonIdFromUrl(p.pokemon.url) < _firstFormId)
          pokemonIdFromUrl(p.pokemon.url),
    };
  }
}

abstract final class CatalogCodec {
  /// Compact `[[id, name], ...]`; the image url is derived from the id.
  static String encode(List<PokemonSummary> items) => jsonEncode([
    for (final p in items) [p.id, p.name],
  ]);

  static List<PokemonSummary> decode(String source) {
    return [
      for (final entry in jsonDecode(source) as List<dynamic>)
        PokemonSummary(
          id: (entry as List<dynamic>)[0] as int,
          name: entry[1] as String,
          imageUrl: spriteUrlFor(entry[0] as int),
        ),
    ];
  }

  static String encodeIds(Set<int> ids) => jsonEncode(ids.toList());

  static Set<int> decodeIds(String source) =>
      (jsonDecode(source) as List<dynamic>).cast<int>().toSet();
}
