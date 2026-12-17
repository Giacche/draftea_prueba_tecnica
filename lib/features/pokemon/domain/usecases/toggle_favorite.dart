import 'package:injectable/injectable.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/domain/favorites_repository.dart';

@injectable
class ToggleFavorite {
  const new(this._repository);

  final FavoritesRepository _repository;

  Future<void> call(PokemonSummary pokemon) => _repository.toggle(pokemon);
}
