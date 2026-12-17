import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/database/app_database.dart';
import 'package:pokedex_app/core/error/exceptions.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';

/// Throws only `CacheException` on failure.
abstract interface class FavoritesLocalDataSource {
  Stream<List<PokemonSummary>> watchAll();

  Future<void> add(PokemonSummary pokemon);

  Future<void> remove(int id);

  Future<bool> contains(int id);
}

@LazySingleton(as: FavoritesLocalDataSource)
class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  new(this._db) : _now = DateTime.now;

  @visibleForTesting
  new withClock(this._db, this._now);

  final AppDatabase _db;
  final DateTime Function() _now;

  @override
  Stream<List<PokemonSummary>> watchAll() {
    final query = _db.select(_db.favorites)
      ..orderBy([(t) => OrderingTerm.desc(t.addedAt)]);
    return query.watch().map(
      (rows) => [
        for (final r in rows)
          PokemonSummary(id: r.id, name: r.name, imageUrl: r.imageUrl),
      ],
    );
  }

  @override
  Future<void> add(PokemonSummary pokemon) => _guard(
    () => _db
        .into(_db.favorites)
        .insertOnConflictUpdate(
          FavoritesCompanion.insert(
            id: Value(pokemon.id),
            name: pokemon.name,
            imageUrl: pokemon.imageUrl,
            addedAt: _now(),
          ),
        ),
  );

  @override
  Future<void> remove(int id) => _guard(
    () => (_db.delete(_db.favorites)..where((t) => t.id.equals(id))).go(),
  );

  @override
  Future<bool> contains(int id) => _guard(() async {
    final row = await (_db.select(
      _db.favorites,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row != null;
  });

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on Object catch (e) {
      throw CacheException(e.toString());
    }
  }
}
