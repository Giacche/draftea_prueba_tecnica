import 'package:equatable/equatable.dart';
import 'package:pokedex_app/core/config/app_config.dart';

/// Where a Pokémon sits in an evolution line, and what triggers the step.
class EvolutionNode extends Equatable {
  const new({
    required this.id,
    required this.name,
    this.minLevel,
    this.item,
    this.children = const [],
  });

  final int id;
  final String name;

  /// Level needed to evolve into this node, when the trigger is a level up.
  final int? minLevel;

  /// Item used to evolve into this node (stones, trades with items, ...).
  final String? item;
  final List<EvolutionNode> children;

  bool get hasEvolutions => children.isNotEmpty;

  String get imageUrl => '${AppConfig.spriteBaseUrl}/$id.png';

  @override
  List<Object?> get props => [id, name, minLevel, item, children];
}

/// Species-level data: text, classification and the evolution line.
class PokemonSpecies extends Equatable {
  const new({
    required this.descriptions,
    required this.genera,
    required this.isLegendary,
    required this.isMythical,
    this.habitat,
    this.evolutionChain,
  });

  /// Pokédex entry by language code (`en`, `es`).
  final Map<String, String> descriptions;

  /// Category by language code, e.g. `Seed Pokémon`.
  final Map<String, String> genera;
  final bool isLegendary;
  final bool isMythical;
  final String? habitat;
  final EvolutionNode? evolutionChain;

  String? description(String languageCode) =>
      descriptions[languageCode] ?? descriptions['en'];

  String? genus(String languageCode) => genera[languageCode] ?? genera['en'];

  @override
  List<Object?> get props => [
    descriptions,
    genera,
    isLegendary,
    isMythical,
    habitat,
    evolutionChain,
  ];
}
