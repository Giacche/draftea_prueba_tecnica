import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_page.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';

abstract interface class PokemonRepository {
  Future<Result<Fetched<PokemonPage>>> getPage({
    required int offset,
    required int limit,
  });

  Future<Result<Fetched<PokemonDetail>>> getDetail(int id);

  /// Every Pokémon stored on the device so far; never touches the network.
  Future<Result<List<PokemonSummary>>> getDownloaded();
}
