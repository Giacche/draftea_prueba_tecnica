import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_species.dart';
import 'package:pokedex_app/features/pokemon/domain/pokemon_insights_repository.dart';

@injectable
class GetPokemonSpecies {
  const new(this._repository);

  final PokemonInsightsRepository _repository;

  Future<Result<Fetched<PokemonSpecies>>> call(int id) =>
      _repository.getSpecies(id);
}
