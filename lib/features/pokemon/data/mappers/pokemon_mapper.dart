import 'package:pokedex_app/core/config/app_config.dart';
import 'package:pokedex_app/core/error/exceptions.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_detail_dto.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_list_dto.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';

String spriteUrlFor(int id) => '${AppConfig.spriteBaseUrl}/$id.png';

/// Extracts the numeric id from `https://pokeapi.co/api/v2/pokemon/25/`.
int pokemonIdFromUrl(String url) {
  final segments = Uri.parse(url).pathSegments.where((s) => s.isNotEmpty);
  final id = segments.isEmpty ? null : int.tryParse(segments.last);
  if (id == null) throw ParsingException('Invalid pokemon url: $url');
  return id;
}

extension PokemonListItemDtoMapper on PokemonListItemDto {
  PokemonSummary toEntity() {
    final id = pokemonIdFromUrl(url);
    return PokemonSummary(id: id, name: name, imageUrl: spriteUrlFor(id));
  }
}

extension PokemonDetailDtoMapper on PokemonDetailDto {
  PokemonDetail toEntity() {
    return PokemonDetail(
      id: id,
      name: name,
      imageUrl:
          sprites.other?.officialArtwork?.frontDefault ??
          sprites.frontDefault ??
          spriteUrlFor(id),
      heightDm: height,
      weightHg: weight,
      types: [for (final t in types) t.type.name],
      stats: [
        for (final s in stats)
          PokemonStat(name: s.stat.name, value: s.baseStat),
      ],
      abilities: [for (final a in abilities) a.ability.name],
    );
  }
}
