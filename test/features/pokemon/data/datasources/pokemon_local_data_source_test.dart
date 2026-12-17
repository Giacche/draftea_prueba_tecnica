import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/core/database/app_database.dart';
import 'package:pokedex_app/features/pokemon/data/datasources/pokemon_local_data_source.dart';

import '../../../../helpers/pokemon_mocks.dart';

void main() {
  late AppDatabase db;
  late PokemonLocalDataSourceImpl local;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    local = PokemonLocalDataSourceImpl(db);
  });

  tearDown(() => db.close());

  test('getAll returns every stored summary ordered by position', () async {
    await local.savePage(offset: 20, items: summaries(21, 2), totalCount: 100);
    await local.savePage(offset: 0, items: summaries(1, 2), totalCount: 100);

    expect((await local.getAll()).map((e) => e.id), [1, 2, 21, 22]);
  });

  group('pages', () {
    test(
      'returns the rows for the requested window ordered by position',
      () async {
        await local.savePage(
          offset: 0,
          items: summaries(1, 20),
          totalCount: 100,
        );
        await local.savePage(
          offset: 20,
          items: summaries(21, 20),
          totalCount: 100,
        );

        final second = await local.getPage(offset: 20, limit: 20);

        expect(second.map((e) => e.id), [for (var i = 21; i <= 40; i++) i]);
        expect(await local.getTotalCount(), 100);
      },
    );

    test('returns an empty list when the window was never cached', () async {
      await local.savePage(offset: 0, items: summaries(1, 20), totalCount: 100);

      expect(await local.getPage(offset: 40, limit: 20), isEmpty);
    });

    test('upserts by id instead of duplicating rows', () async {
      await local.savePage(offset: 0, items: summaries(1, 5), totalCount: 10);
      await local.savePage(offset: 0, items: summaries(1, 5), totalCount: 10);

      expect(await local.getPage(offset: 0, limit: 20), hasLength(5));
    });
  });

  group('details', () {
    test('saves and reads a detail with its timestamp', () async {
      final at = DateTime(2026, 1, 1, 12);
      final dated = PokemonLocalDataSourceImpl.withClock(db, () => at);

      await dated.saveDetail(pikachuDetail);
      final cached = await dated.getDetail(25);

      expect(cached!.detail, pikachuDetail);
      expect(cached.cachedAt, at);
    });

    test('returns null for an unknown id', () async {
      expect(await local.getDetail(999), isNull);
    });
  });

  test('clear removes everything', () async {
    await local.savePage(offset: 0, items: summaries(1, 5), totalCount: 10);
    await local.saveDetail(pikachuDetail);

    await local.clear();

    expect(await local.getPage(offset: 0, limit: 20), isEmpty);
    expect(await local.getDetail(25), isNull);
    expect(await local.getTotalCount(), isNull);
  });
}
