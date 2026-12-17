import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_species.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';

/// Read-only extras on top of the list and detail: species data, the whole
/// catalog for search, and type membership for filtering.
abstract interface class PokemonInsightsRepository {
  /// Species text, classification and evolution line, with the chain
  /// already resolved.
  Future<Result<Fetched<PokemonSpecies>>> getSpecies(int id);

  /// Every Pokémon (id and name only), used for local search.
  Future<Result<Fetched<List<PokemonSummary>>>> getCatalog();

  /// Ids of the Pokémon that have [type].
  Future<Result<Fetched<Set<int>>>> getIdsByType(String type);
}
