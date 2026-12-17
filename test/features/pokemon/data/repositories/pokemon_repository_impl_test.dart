import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/core/config/app_config.dart';
import 'package:pokedex_app/core/error/exceptions.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/core/observability/error_reporter.dart';
import 'package:pokedex_app/features/pokemon/data/datasources/pokemon_local_data_source.dart';
import 'package:pokedex_app/features/pokemon/data/datasources/pokemon_remote_data_source.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_detail_dto.dart';
import 'package:pokedex_app/features/pokemon/data/dtos/pokemon_list_dto.dart';
import 'package:pokedex_app/features/pokemon/data/repositories/pokemon_repository_impl.dart';

import '../../../../helpers/pokemon_mocks.dart';

class _MockRemote extends Mock implements PokemonRemoteDataSource;

class _MockLocal extends Mock implements PokemonLocalDataSource;

class _MockReporter extends Mock implements ErrorReporter;

void main() {
  late _MockRemote remote;
  late _MockLocal local;
  late _MockReporter reporter;
  late DateTime now;
  late PokemonRepositoryImpl repository;

  final listDto = PokemonListResponseDto.fromJson(listJson);
  final detailDto = PokemonDetailDto.fromJson(detailJson);

  setUpAll(() {
    registerFallbackValue(pikachuDetail);
    registerFallbackValue(<Never>[]);
  });

  setUp(() {
    remote = _MockRemote();
    local = _MockLocal();
    reporter = _MockReporter();
    now = DateTime(2026, 1, 2, 12);
    repository = PokemonRepositoryImpl.withClock(
      remote,
      local,
      reporter,
      () => now,
    );

    when(
      () => local.savePage(
        offset: any(named: 'offset'),
        items: any(named: 'items'),
        totalCount: any(named: 'totalCount'),
      ),
    ).thenAnswer((_) async {});
    when(() => local.saveDetail(any())).thenAnswer((_) async {});
  });

  group('getPage', () {
    void stubRemoteFailure(AppException e) {
      when(
        () => remote.fetchPage(
          offset: any(named: 'offset'),
          limit: any(named: 'limit'),
        ),
      ).thenThrow(e);
    }

    test('returns remote data and writes it through to the cache', () async {
      when(() => remote.fetchPage(offset: 0, limit: 2))
          .thenAnswer((_) async => listDto);

      final result = await repository.getPage(offset: 0, limit: 2);

      final fetched = result.valueOrNull!;
      expect(fetched.isFromCache, isFalse);
      expect(fetched.data.items.map((e) => e.id), [1, 2]);
      expect(fetched.data.hasMore, isTrue);
      verify(
        () => local.savePage(
          offset: 0,
          items: fetched.data.items,
          totalCount: 1302,
        ),
      ).called(1);
    });

    test('still returns remote data when the cache write fails', () async {
      when(() => remote.fetchPage(offset: 0, limit: 2))
          .thenAnswer((_) async => listDto);
      when(
        () => local.savePage(
          offset: any(named: 'offset'),
          items: any(named: 'items'),
          totalCount: any(named: 'totalCount'),
        ),
      ).thenThrow(const CacheException());

      final result = await repository.getPage(offset: 0, limit: 2);

      expect(result.valueOrNull, isNotNull);
      verify(() => reporter.report(any(), any(), any())).called(1);
    });

    test('falls back to the cached window when offline', () async {
      stubRemoteFailure(const NetworkException());
      when(() => local.getPage(offset: 20, limit: 20))
          .thenAnswer((_) async => summaries(21, 20));
      when(() => local.getTotalCount()).thenAnswer((_) async => 100);

      final result = await repository.getPage(offset: 20, limit: 20);

      final fetched = result.valueOrNull!;
      expect(fetched.isFromCache, isTrue);
      expect(fetched.data.items.first.id, 21);
      expect(fetched.data.items, hasLength(20));
      expect(fetched.data.hasMore, isTrue);
    });

    test(
      'reports hasMore false when the cached window is the last one',
      () async {
        stubRemoteFailure(const NetworkException());
        when(() => local.getPage(offset: 80, limit: 20))
            .thenAnswer((_) async => summaries(81, 20));
        when(() => local.getTotalCount()).thenAnswer((_) async => 100);

        final result = await repository.getPage(offset: 80, limit: 20);

        expect(result.valueOrNull!.data.hasMore, isFalse);
      },
    );

    test(
      'returns the network failure when offline and nothing is cached',
      () async {
        stubRemoteFailure(const NetworkException());
        when(() => local.getPage(offset: 0, limit: 20))
            .thenAnswer((_) async => []);

        final result = await repository.getPage(offset: 0, limit: 20);

        expect(result.failureOrNull, const NetworkFailure());
      },
    );

    test('maps server errors and still tries the cache', () async {
      stubRemoteFailure(const ServerException(503));
      when(() => local.getPage(offset: 0, limit: 20))
          .thenAnswer((_) async => []);

      final result = await repository.getPage(offset: 0, limit: 20);

      expect(result.failureOrNull, const ServerFailure(statusCode: 503));
    });

    test('does not mask a 404 with cached data', () async {
      stubRemoteFailure(const NotFoundException());

      final result = await repository.getPage(offset: 0, limit: 20);

      expect(result.failureOrNull, const NotFoundFailure());
      verifyNever(
        () => local.getPage(
          offset: any(named: 'offset'),
          limit: any(named: 'limit'),
        ),
      );
    });

    test('reports and maps unexpected errors to UnknownFailure', () async {
      when(
        () => remote.fetchPage(
          offset: any(named: 'offset'),
          limit: any(named: 'limit'),
        ),
      ).thenThrow(StateError('boom'));

      final result = await repository.getPage(offset: 0, limit: 20);

      expect(result.failureOrNull, const UnknownFailure());
      verify(() => reporter.report(any(), any(), any())).called(1);
    });
  });

  group('cache read budget', () {
    test('gives up when the metadata read never finishes', () {
      fakeAsync((async) {
        when(
          () => remote.fetchPage(
            offset: any(named: 'offset'),
            limit: any(named: 'limit'),
          ),
        ).thenThrow(const NetworkException());
        when(() => local.getPage(offset: 0, limit: 20))
            .thenAnswer((_) async => summaries(1, 20));
        when(() => local.getTotalCount())
            .thenAnswer((_) => Completer<int?>().future);

        Object? failure;
        unawaited(
          repository
              .getPage(offset: 0, limit: 20)
              .then((r) => failure = r.failureOrNull),
        );
        async.elapse(const Duration(seconds: 2));
        expect(failure, isNull, reason: 'still inside the limit');
        async.elapse(const Duration(seconds: 2));

        expect(failure, isA<NetworkFailure>());
      });
    });
  });

  group('getDetail', () {
    CachedDetail cachedAt(DateTime at) => CachedDetail(pikachuDetail, at);

    test('serves a fresh cache entry without calling the network', () async {
      when(() => local.getDetail(25)).thenAnswer(
        (_) async => cachedAt(now.subtract(const Duration(hours: 1))),
      );

      final result = await repository.getDetail(25);

      expect(result.valueOrNull!.data, pikachuDetail);
      expect(result.valueOrNull!.isFromCache, isFalse);
      verifyNever(() => remote.fetchDetail(any()));
    });

    test('refetches and overwrites a stale entry (remote wins)', () async {
      when(() => local.getDetail(25))
          .thenAnswer((_) async => cachedAt(now.subtract(AppConfig.cacheTtl)));
      when(() => remote.fetchDetail(25)).thenAnswer((_) async => detailDto);

      final result = await repository.getDetail(25);

      expect(result.valueOrNull!.data.imageUrl, 'https://img.test/art.png');
      verify(() => local.saveDetail(any())).called(1);
    });

    test('fetches when nothing is cached', () async {
      when(() => local.getDetail(25)).thenAnswer((_) async => null);
      when(() => remote.fetchDetail(25)).thenAnswer((_) async => detailDto);

      final result = await repository.getDetail(25);

      expect(result.valueOrNull!.isFromCache, isFalse);
    });

    test('serves the stale entry flagged as cache when offline', () async {
      when(() => local.getDetail(25)).thenAnswer(
        (_) async => cachedAt(now.subtract(const Duration(days: 3))),
      );
      when(() => remote.fetchDetail(25)).thenThrow(const NetworkException());

      final result = await repository.getDetail(25);

      expect(result.valueOrNull!.data, pikachuDetail);
      expect(result.valueOrNull!.isFromCache, isTrue);
    });

    test('fails when offline and nothing is cached', () async {
      when(() => local.getDetail(25)).thenAnswer((_) async => null);
      when(() => remote.fetchDetail(25)).thenThrow(const NetworkException());

      final result = await repository.getDetail(25);

      expect(result.failureOrNull, const NetworkFailure());
    });

    test('maps 404 to NotFoundFailure even with a stale entry', () async {
      when(() => local.getDetail(25)).thenAnswer(
        (_) async => cachedAt(now.subtract(const Duration(days: 3))),
      );
      when(() => remote.fetchDetail(25)).thenThrow(const NotFoundException());

      final result = await repository.getDetail(25);

      expect(result.failureOrNull, const NotFoundFailure());
    });

    test('ignores a broken cache read and goes to the network', () async {
      when(() => local.getDetail(25)).thenThrow(const CacheException());
      when(() => remote.fetchDetail(25)).thenAnswer((_) async => detailDto);

      final result = await repository.getDetail(25);

      expect(result.valueOrNull, isNotNull);
    });
  });

  group('getDownloaded', () {
    test('returns the stored summaries without touching the remote', () async {
      when(() => local.getAll()).thenAnswer((_) async => summaries(1, 3));

      final result = await repository.getDownloaded();

      expect(result.valueOrNull!.map((p) => p.id), [1, 2, 3]);
      verifyZeroInteractions(remote);
    });

    test('maps a storage error to a failure and reports it', () async {
      when(() => local.getAll()).thenThrow(const CacheException('boom'));

      final result = await repository.getDownloaded();

      expect(result.failureOrNull, isA<CacheFailure>());
      verify(() => reporter.report('Pokemon - Downloaded', any(), any()))
          .called(1);
    });
  });
}
