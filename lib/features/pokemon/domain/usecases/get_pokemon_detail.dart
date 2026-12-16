import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon/domain/pokemon_repository.dart';

@lazySingleton
class GetPokemonDetail {
  const GetPokemonDetail(this._repository);

  final PokemonRepository _repository;

  Future<Result<Fetched<PokemonDetail>>> call(int id) =>
      _repository.getDetail(id);
}
