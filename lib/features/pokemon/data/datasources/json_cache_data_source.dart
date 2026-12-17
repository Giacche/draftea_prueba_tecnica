import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/database/app_database.dart';
import 'package:pokedex_app/core/error/exceptions.dart';

class CachedJson {
  const new(this.json, this.cachedAt);

  final String json;
  final DateTime cachedAt;
}

/// Throws only `CacheException` on failure.
abstract interface class JsonCacheDataSource {
  Future<CachedJson?> read(String key);

  Future<void> write(String key, String json);
}

@LazySingleton(as: JsonCacheDataSource)
class JsonCacheDataSourceImpl implements JsonCacheDataSource {
  new(this._db) : _now = DateTime.now;

  @visibleForTesting
  new withClock(this._db, this._now);

  final AppDatabase _db;
  final DateTime Function() _now;

  @override
  Future<CachedJson?> read(String key) async {
    try {
      final row = await (_db.select(
        _db.jsonCache,
      )..where((t) => t.key.equals(key))).getSingleOrNull();
      return row == null ? null : CachedJson(row.json, row.cachedAt);
    } on Object catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<void> write(String key, String json) async {
    try {
      await _db
          .into(_db.jsonCache)
          .insertOnConflictUpdate(
            JsonCacheCompanion.insert(key: key, json: json, cachedAt: _now()),
          );
    } on Object catch (e) {
      throw CacheException(e.toString());
    }
  }
}
