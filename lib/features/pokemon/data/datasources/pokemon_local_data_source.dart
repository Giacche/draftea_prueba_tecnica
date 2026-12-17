import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/database/app_database.dart';
import 'package:pokedex_app/core/error/exceptions.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';

class CachedDetail {
  const new(this.detail, this.cachedAt);

  final PokemonDetail detail;
  final DateTime cachedAt;
}

/// Throws only `CacheException` on failure.
abstract interface class PokemonLocalDataSource {
  Future<void> savePage({
    required int offset,
    required List<PokemonSummary> items,
    required int totalCount,
  });

  /// Rows whose global position is in `[offset, offset + limit)`.
  Future<List<PokemonSummary>> getPage({
    required int offset,
    required int limit,
  });

  /// Every stored summary, ordered by position.
  Future<List<PokemonSummary>> getAll();

  Future<int?> getTotalCount();

  Future<void> saveDetail(PokemonDetail detail);

  Future<CachedDetail?> getDetail(int id);

  Future<void> clear();
}

const _totalCountKey = 'total_count';

@LazySingleton(as: PokemonLocalDataSource)
class PokemonLocalDataSourceImpl implements PokemonLocalDataSource {
  new(this._db) : _now = DateTime.now;

  @visibleForTesting
  new withClock(this._db, this._now);

  final AppDatabase _db;
  final DateTime Function() _now;

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on Object catch (e) {
      if (e is AppException) rethrow;
      throw CacheException(e.toString());
    }
  }

  @override
  Future<void> savePage({
    required int offset,
    required List<PokemonSummary> items,
    required int totalCount,
  }) {
    return _guard(() {
      final now = _now();
      return _db.transaction(() async {
        await _db.batch((batch) {
          batch.insertAllOnConflictUpdate(_db.pokemonSummaries, [
            for (var i = 0; i < items.length; i++)
              PokemonSummariesCompanion.insert(
                id: Value(items[i].id),
                name: items[i].name,
                imageUrl: items[i].imageUrl,
                position: offset + i,
                cachedAt: now,
              ),
          ]);
        });
        await _db
            .into(_db.cacheMeta)
            .insertOnConflictUpdate(
              CacheMetaCompanion.insert(
                key: _totalCountKey,
                value: '$totalCount',
              ),
            );
      });
    });
  }

  @override
  Future<List<PokemonSummary>> getPage({
    required int offset,
    required int limit,
  }) {
    return _guard(() async {
      final query = _db.select(_db.pokemonSummaries)
        ..where(
          (t) =>
              t.position.isBiggerOrEqualValue(offset) &
              t.position.isSmallerThanValue(offset + limit),
        )
        ..orderBy([(t) => OrderingTerm.asc(t.position)]);
      final rows = await query.get();
      return [
        for (final r in rows)
          PokemonSummary(id: r.id, name: r.name, imageUrl: r.imageUrl),
      ];
    });
  }

  @override
  Future<List<PokemonSummary>> getAll() {
    return _guard(() async {
      final rows = await (_db.select(
        _db.pokemonSummaries,
      )..orderBy([(t) => OrderingTerm.asc(t.position)])).get();
      return [
        for (final r in rows)
          PokemonSummary(id: r.id, name: r.name, imageUrl: r.imageUrl),
      ];
    });
  }

  @override
  Future<int?> getTotalCount() {
    return _guard(() async {
      final row = await (_db.select(
        _db.cacheMeta,
      )..where((t) => t.key.equals(_totalCountKey))).getSingleOrNull();
      return row == null ? null : int.tryParse(row.value);
    });
  }

  @override
  Future<void> saveDetail(PokemonDetail detail) {
    return _guard(() async {
      await _db
          .into(_db.pokemonDetails)
          .insertOnConflictUpdate(
            PokemonDetailsCompanion.insert(
              id: Value(detail.id),
              name: detail.name,
              imageUrl: detail.imageUrl,
              height: detail.heightDm,
              weight: detail.weightHg,
              typesJson: jsonEncode(detail.types),
              statsJson: jsonEncode([
                for (final s in detail.stats)
                  {'name': s.name, 'value': s.value},
              ]),
              abilitiesJson: jsonEncode(detail.abilities),
              cachedAt: _now(),
            ),
          );
    });
  }

  @override
  Future<CachedDetail?> getDetail(int id) {
    return _guard(() async {
      final row = await (_db.select(
        _db.pokemonDetails,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return null;
      final stats = (jsonDecode(row.statsJson) as List<dynamic>)
          .cast<Map<String, dynamic>>();
      return CachedDetail(
        PokemonDetail(
          id: row.id,
          name: row.name,
          imageUrl: row.imageUrl,
          heightDm: row.height,
          weightHg: row.weight,
          types: (jsonDecode(row.typesJson) as List<dynamic>).cast<String>(),
          stats: [
            for (final s in stats)
              PokemonStat(name: s['name'] as String, value: s['value'] as int),
          ],
          abilities: (jsonDecode(row.abilitiesJson) as List<dynamic>)
              .cast<String>(),
        ),
        row.cachedAt,
      );
    });
  }

  @override
  Future<void> clear() {
    return _guard(() async {
      await _db.transaction(() async {
        await _db.delete(_db.pokemonSummaries).go();
        await _db.delete(_db.pokemonDetails).go();
        await _db.delete(_db.cacheMeta).go();
      });
    });
  }
}
