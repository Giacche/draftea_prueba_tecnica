import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';

/// Pokémon the user marked. Always local, so it works offline.
abstract interface class FavoritesRepository {
  /// Most recently added first.
  Stream<List<PokemonSummary>> watch();

  Future<void> toggle(PokemonSummary pokemon);
}
