import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/core/config/app_config.dart';
import 'package:pokedex_app/core/error/exceptions.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/core/observability/error_reporter.dart';
import 'package:pokedex_app/features/pokemon/data/datasources/json_cache_data_source.dart';
import 'package:pokedex_app/features/pokemon/data/repositories/cached_resource.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';

class _MockCache extends Mock implements JsonCacheDataSource;

class _MockReporter extends Mock implements ErrorReporter;

void main() {
  late _MockCache cache;
  late _MockReporter reporter;
  late DateTime now;
  late CachedResource resource;
  var fetches = 0;

  final cachedAt = DateTime(2026, 1, 2, 12);

  setUp(() {
    cache = _MockCache();
    reporter = _MockReporter();
    now = cachedAt;
    fetches = 0;
    resource = CachedResource.withClock(cache, reporter, () => now);
    when(() => cache.write(any(), any())).thenAnswer((_) async {});
  });

  Future<Object?> load(Future<int> Function() fetch) async {
    final result = await resource.load<int>(
      key: 'k',
      context: 'test',
      fetch: () {
        fetches++;
        return fetch();
      },
      encode: (v) => '$v',
      decode: int.parse,
    );
    final outcome = result.when<Object?>(success: (v) => v, failure: (f) => f);
    return outcome;
  }

  test('serves a fresh cached value without fetching', () async {
    when(() => cache.read('k'))
        .thenAnswer((_) async => CachedJson('7', cachedAt));
    now = cachedAt.add(AppConfig.cacheTtl - const Duration(minutes: 1));

    expect(await load(() async => 1), const Fetched(7));
    expect(fetches, 0);
  });

  test('fetches on a miss and writes the value back', () async {
    when(() => cache.read('k')).thenAnswer((_) async => null);

    expect(await load(() async => 3), const Fetched(3));
    await Future<void>.delayed(Duration.zero);
    verify(() => cache.write('k', '3')).called(1);
  });

  test('refetches once the cache is stale', () async {
    when(() => cache.read('k'))
        .thenAnswer((_) async => CachedJson('7', cachedAt));
    now = cachedAt.add(AppConfig.cacheTtl + const Duration(minutes: 1));

    expect(await load(() async => 9), const Fetched(9));
  });

  test('falls back to the stale value when the network fails', () async {
    when(() => cache.read('k'))
        .thenAnswer((_) async => CachedJson('7', cachedAt));
    now = cachedAt.add(AppConfig.cacheTtl + const Duration(days: 1));

    expect(
      await load(() async => throw const NetworkException()),
      const Fetched(7, isFromCache: true),
    );
  });

  test('never masks a 404 with stale data', () async {
    when(() => cache.read('k'))
        .thenAnswer((_) async => CachedJson('7', cachedAt));
    now = cachedAt.add(AppConfig.cacheTtl + const Duration(days: 1));

    expect(
      await load(() async => throw const NotFoundException()),
      const NotFoundFailure(),
    );
  });

  test('reports the failure when there is nothing cached', () async {
    when(() => cache.read('k')).thenAnswer((_) async => null);

    expect(
      await load(() async => throw const NetworkException()),
      const NetworkFailure(),
    );
    verify(() => reporter.report('test', any(), any())).called(1);
  });

  test('treats a corrupt entry as a miss', () async {
    when(() => cache.read('k'))
        .thenAnswer((_) async => CachedJson('oops', cachedAt));

    expect(await load(() async => 5), const Fetched(5));
  });

  test('a failing write never hides fresh data', () async {
    when(() => cache.read('k')).thenAnswer((_) async => null);
    when(() => cache.write(any(), any())).thenThrow(const CacheException());

    expect(await load(() async => 5), const Fetched(5));
  });
}
