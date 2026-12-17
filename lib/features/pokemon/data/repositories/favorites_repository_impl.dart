import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/error/exceptions.dart';
import 'package:pokedex_app/core/observability/error_reporter.dart';
import 'package:pokedex_app/features/pokemon/data/datasources/favorites_local_data_source.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/domain/favorites_repository.dart';

@LazySingleton(as: FavoritesRepository)
class FavoritesRepositoryImpl implements FavoritesRepository {
  const new(this._local, this._reporter);

  final FavoritesLocalDataSource _local;
  final ErrorReporter _reporter;

  @override
  Stream<List<PokemonSummary>> watch() => _local.watchAll();

  @override
  Future<void> toggle(PokemonSummary pokemon) async {
    try {
      if (await _local.contains(pokemon.id)) {
        await _local.remove(pokemon.id);
      } else {
        await _local.add(pokemon);
      }
    } on AppException catch (e, st) {
      _reporter.report('Pokemon - Favorite toggle', e, st);
    }
  }
}
