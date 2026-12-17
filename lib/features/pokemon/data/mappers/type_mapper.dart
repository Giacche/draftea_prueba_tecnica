import 'dart:convert';

import 'package:pokedex_app/features/pokemon/data/dtos/type_dto.dart';
import 'package:pokedex_app/features/pokemon/data/mappers/pokemon_mapper.dart';

/// Ids from this number up are alternate forms (Mega, Gigantamax, ...) that
/// have no species page of their own.
const _firstFormId = 10000;

extension TypeDtoMapper on TypeDto {
  Set<int> toIds() {
    return {
      for (final p in pokemon)
        if (pokemonIdFromUrl(p.pokemon.url) < _firstFormId)
          pokemonIdFromUrl(p.pokemon.url),
    };
  }
}

abstract final class TypeIdsCodec {
  static String encode(Set<int> ids) => jsonEncode(ids.toList());

  static Set<int> decode(String source) =>
      (jsonDecode(source) as List<dynamic>).cast<int>().toSet();
}
