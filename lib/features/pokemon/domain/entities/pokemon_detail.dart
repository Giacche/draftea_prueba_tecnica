import 'package:equatable/equatable.dart';
import 'package:pokedex_app/core/config/app_config.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';

class PokemonStat extends Equatable {
  const new({required this.name, required this.value});

  final String name;
  final int value;

  @override
  List<Object?> get props => [name, value];
}

class PokemonDetail extends Equatable {
  const new({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.heightDm,
    required this.weightHg,
    required this.types,
    required this.stats,
    required this.abilities,
  });

  final int id;
  final String name;
  final String imageUrl;

  /// Decimetres, as returned by the API.
  final int heightDm;

  /// Hectograms, as returned by the API.
  final int weightHg;
  final List<String> types;
  final List<PokemonStat> stats;
  final List<String> abilities;

  /// Thumbnail form, used to save the Pokémon as a favorite.
  PokemonSummary get summary => PokemonSummary(
    id: id,
    name: name,
    imageUrl: '${AppConfig.spriteBaseUrl}/$id.png',
  );

  double get heightMeters => heightDm / 10;
  double get weightKg => weightHg / 10;

  @override
  List<Object?> get props => [
    id,
    name,
    imageUrl,
    heightDm,
    weightHg,
    types,
    stats,
    abilities,
  ];
}
