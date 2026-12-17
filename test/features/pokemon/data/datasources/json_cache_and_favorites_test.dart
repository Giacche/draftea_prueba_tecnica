import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/core/database/app_database.dart';
import 'package:pokedex_app/features/pokemon/data/datasources/favorites_local_data_source.dart';
import 'package:pokedex_app/features/pokemon/data/datasources/json_cache_data_source.dart';

import '../../../../helpers/pokemon_mocks.dart';

void main() {
  late AppDatabase db;
  var now = DateTime(2026);

  setUp(() {
    now = DateTime(2026);
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() => db.close());

  group('JsonCacheDataSource', () {
    test('returns null for an unknown key', () async {
      final cache = JsonCacheDataSourceImpl.withClock(db, () => now);

      expect(await cache.read('nope'), isNull);
    });

    test('stores and overwrites a value with its timestamp', () async {
      final cache = JsonCacheDataSourceImpl.withClock(db, () => now);

      await cache.write('k', '1');
      now = DateTime(2026, 1, 2);
      await cache.write('k', '2');

      final entry = (await cache.read('k'))!;
      expect(entry.json, '2');
      expect(entry.cachedAt, DateTime(2026, 1, 2));
    });
  });

  group('FavoritesLocalDataSource', () {
    test('adds, lists newest first, and removes', () async {
      final favorites = FavoritesLocalDataSourceImpl.withClock(db, () => now);

      await favorites.add(bulbasaurSummary);
      now = DateTime(2026, 1, 2);
      await favorites.add(pikachuSummary);

      expect((await favorites.watchAll().first).map((p) => p.id), [25, 1]);
      expect(await favorites.contains(25), isTrue);

      await favorites.remove(25);
      expect(await favorites.contains(25), isFalse);
    });

    test('adding the same Pokémon twice keeps one row', () async {
      final favorites = FavoritesLocalDataSourceImpl.withClock(db, () => now);

      await favorites.add(pikachuSummary);
      await favorites.add(pikachuSummary);

      expect(await favorites.watchAll().first, [pikachuSummary]);
    });
  });
}
