import 'package:injectable/injectable.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/domain/favorites_repository.dart';

@injectable
class WatchFavorites {
  const new(this._repository);

  final FavoritesRepository _repository;

  Stream<List<PokemonSummary>> call() => _repository.watch();
}
