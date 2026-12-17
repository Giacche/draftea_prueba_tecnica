import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/domain/pokemon_repository.dart';

@injectable
class GetDownloadedPokemon {
  const new(this._repository);

  final PokemonRepository _repository;

  Future<Result<List<PokemonSummary>>> call() => _repository.getDownloaded();
}
