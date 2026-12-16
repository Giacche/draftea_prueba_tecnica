import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_page.dart';

abstract interface class PokemonRepository {
  Future<Result<Fetched<PokemonPage>>> getPage({
    required int offset,
    required int limit,
  });

  Future<Result<Fetched<PokemonDetail>>> getDetail(int id);
}
