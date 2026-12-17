import 'dart:convert';

import 'package:pokedex_app/features/pokemon/data/dtos/evolution_chain_dto.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_species_dto.dart';
import 'package:pokedex_app/features/pokemon/data/mappers/pokemon_mapper.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_species.dart';

/// Languages kept from the API: the app ships `en` and `es`, and storing every
/// translation would bloat the cache for nothing.
const supportedLanguages = {'en', 'es'};

extension PokemonSpeciesDtoMapper on PokemonSpeciesDto {
  /// The chain is attached by the repository once it has been fetched.
  PokemonSpecies toEntity({EvolutionNode? chain}) {
    final descriptions = <String, String>{};
    for (final entry in flavorTextEntries) {
      final lang = entry.language.name;
      if (!supportedLanguages.contains(lang)) continue;
      // Entries are ordered oldest to newest: keep the latest per language.
      descriptions[lang] = _clean(entry.flavorText);
    }
    return PokemonSpecies(
      descriptions: descriptions,
      genera: {
        for (final g in genera)
          if (supportedLanguages.contains(g.language.name))
            g.language.name: g.genus,
      },
      isLegendary: isLegendary,
      isMythical: isMythical,
      habitat: habitat?.name,
      evolutionChain: chain,
    );
  }

  /// Id of the evolution chain, parsed from `.../evolution-chain/10/`.
  int? get evolutionChainId {
    final url = evolutionChain?.url;
    if (url == null) return null;
    final segments = Uri.parse(url).pathSegments.where((s) => s.isNotEmpty);
    return segments.isEmpty ? null : int.tryParse(segments.last);
  }
}

/// Game text uses form feeds and soft line breaks for the in-game box.
String _clean(String raw) =>
    raw.replaceAll(RegExp(r'[\n\f\r]+'), ' ').replaceAll('  ', ' ').trim();

extension ChainLinkDtoMapper on ChainLinkDto {
  EvolutionNode toEntity() {
    final detail = evolutionDetails.isEmpty ? null : evolutionDetails.first;
    return EvolutionNode(
      id: pokemonIdFromUrl(species.url),
      name: species.name,
      minLevel: detail?.minLevel,
      item: detail?.item?.name,
      children: [for (final next in evolvesTo) next.toEntity()],
    );
  }
}

/// JSON used by the local cache; keeps the entity free of serialization.
abstract final class SpeciesCodec {
  static String encode(PokemonSpecies species) => jsonEncode({
    'descriptions': species.descriptions,
    'genera': species.genera,
    'legendary': species.isLegendary,
    'mythical': species.isMythical,
    'habitat': species.habitat,
    'chain': species.evolutionChain == null
        ? null
        : _nodeToJson(species.evolutionChain!),
  });

  static PokemonSpecies decode(String source) {
    final json = jsonDecode(source) as Map<String, dynamic>;
    final chain = json['chain'] as Map<String, dynamic>?;
    return PokemonSpecies(
      descriptions: (json['descriptions'] as Map<String, dynamic>)
          .cast<String, String>(),
      genera: (json['genera'] as Map<String, dynamic>).cast<String, String>(),
      isLegendary: json['legendary'] as bool,
      isMythical: json['mythical'] as bool,
      habitat: json['habitat'] as String?,
      evolutionChain: chain == null ? null : _nodeFromJson(chain),
    );
  }

  static Map<String, dynamic> _nodeToJson(EvolutionNode n) => {
    'id': n.id,
    'name': n.name,
    'minLevel': n.minLevel,
    'item': n.item,
    'children': [for (final c in n.children) _nodeToJson(c)],
  };

  static EvolutionNode _nodeFromJson(Map<String, dynamic> json) =>
      EvolutionNode(
        id: json['id'] as int,
        name: json['name'] as String,
        minLevel: json['minLevel'] as int?,
        item: json['item'] as String?,
        children: [
          for (final c in json['children'] as List<dynamic>)
            _nodeFromJson(c as Map<String, dynamic>),
        ],
      );
}
