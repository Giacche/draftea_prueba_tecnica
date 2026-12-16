import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_page.dart';
import 'package:pokedex_app/features/pokemon/domain/pokemon_repository.dart';

@lazySingleton
class GetPokemonPage {
  const GetPokemonPage(this._repository);

  final PokemonRepository _repository;

  Future<Result<Fetched<PokemonPage>>> call({
    required int offset,
    required int limit,
  }) =>
      _repository.getPage(offset: offset, limit: limit);
}
