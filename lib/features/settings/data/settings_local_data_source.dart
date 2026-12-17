import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/database/app_database.dart';
import 'package:pokedex_app/core/error/exceptions.dart';

/// Throws only `CacheException` on failure.
abstract interface class SettingsLocalDataSource {
  Future<String?> read(String key);

  Future<void> write(String key, String value);
}

@LazySingleton(as: SettingsLocalDataSource)
class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  const new(this._db);

  final AppDatabase _db;

  @override
  Future<String?> read(String key) async {
    try {
      final row = await (_db.select(
        _db.settings,
      )..where((t) => t.key.equals(key))).getSingleOrNull();
      return row?.value;
    } on Object catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<void> write(String key, String value) async {
    try {
      await _db
          .into(_db.settings)
          .insertOnConflictUpdate(
            SettingsCompanion.insert(key: key, value: value),
          );
    } on Object catch (e) {
      throw CacheException(e.toString());
    }
  }
}
