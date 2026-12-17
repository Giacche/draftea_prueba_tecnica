import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_species.dart';

/// Read-only extras on top of the list and detail: species data and type
/// membership for filtering.
abstract interface class PokemonInsightsRepository {
  /// Species text, classification and evolution line, with the chain
  /// already resolved.
  Future<Result<Fetched<PokemonSpecies>>> getSpecies(int id);

  /// Ids of the Pokémon that have [type].
  Future<Result<Fetched<Set<int>>>> getIdsByType(String type);
}
