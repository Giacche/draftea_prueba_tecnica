import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/config/app_config.dart';
import 'package:pokedex_app/core/error/exception_mapper.dart';
import 'package:pokedex_app/core/error/exceptions.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/core/observability/error_reporter.dart';
import 'package:pokedex_app/features/pokemon/data/datasources/pokemon_local_data_source.dart';
import 'package:pokedex_app/features/pokemon/data/datasources/pokemon_remote_data_source.dart';
import 'package:pokedex_app/features/pokemon/data/mappers/pokemon_mapper.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_page.dart';
import 'package:pokedex_app/features/pokemon/domain/pokemon_repository.dart';

/// Cache policy
/// - Pages: network-first. A successful response is written through to the
///   local store; if the remote fails, the same window is read back by global
///   position. The remote always wins over cached data.
/// - Details: cache-first while fresh (< [AppConfig.cacheTtl]); otherwise
///   network-first, falling back to the stale entry if the remote fails.
@LazySingleton(as: PokemonRepository)
class PokemonRepositoryImpl implements PokemonRepository {
  PokemonRepositoryImpl(this._remote, this._local, this._reporter)
      : _now = DateTime.now;

  @visibleForTesting
  PokemonRepositoryImpl.withClock(
    this._remote,
    this._local,
    this._reporter,
    this._now,
  );

  final PokemonRemoteDataSource _remote;
  final PokemonLocalDataSource _local;
  final ErrorReporter _reporter;
  final DateTime Function() _now;

  @override
  Future<Result<Fetched<PokemonPage>>> getPage({
    required int offset,
    required int limit,
  }) async {
    try {
      final dto = await _remote.fetchPage(offset: offset, limit: limit);
      final items = dto.results.map((e) => e.toEntity()).toList();
      await _saveQuietly(
        () => _local.savePage(
          offset: offset,
          items: items,
          totalCount: dto.count,
        ),
      );
      return Success(
        Fetched(
          PokemonPage(
            items: items,
            hasMore: dto.next != null,
            totalCount: dto.count,
          ),
        ),
      );
    } on AppException catch (e, st) {
      _reporter.report('Pokemon - List', e, st);
      return _pageFromCache(offset: offset, limit: limit, remoteError: e);
    } on Object catch (e, st) {
      _reporter.report('Pokemon - List', e, st);
      return const Failed(UnknownFailure());
    }
  }

  Future<Result<Fetched<PokemonPage>>> _pageFromCache({
    required int offset,
    required int limit,
    required AppException remoteError,
  }) async {
    // A missing resource is a real answer, not an outage: do not mask it.
    if (remoteError is NotFoundException) {
      return Failed(failureFromException(remoteError));
    }
    try {
      final cached = await _local.getPage(offset: offset, limit: limit);
      if (cached.isEmpty) return Failed(failureFromException(remoteError));
      final total = await _local.getTotalCount();
      final hasMore = total != null && offset + cached.length < total;
      return Success(
        Fetched(
          PokemonPage(items: cached, hasMore: hasMore, totalCount: total),
          isFromCache: true,
        ),
      );
    } on AppException catch (e, st) {
      _reporter.report('Pokemon - List cache', e, st);
      return Failed(failureFromException(remoteError));
    }
  }

  @override
  Future<Result<Fetched<PokemonDetail>>> getDetail(int id) async {
    CachedDetail? cached;
    try {
      cached = await _local.getDetail(id);
    } on AppException catch (e, st) {
      _reporter.report('Pokemon - Detail cache', e, st);
    }

    if (cached != null && _isFresh(cached)) {
      return Success(Fetched(cached.detail));
    }

    try {
      final detail = (await _remote.fetchDetail(id)).toEntity();
      await _saveQuietly(() => _local.saveDetail(detail));
      return Success(Fetched(detail));
    } on AppException catch (e, st) {
      _reporter.report('Pokemon - Detail', e, st);
      if (cached != null && e is! NotFoundException) {
        return Success(Fetched(cached.detail, isFromCache: true));
      }
      return Failed(failureFromException(e));
    } on Object catch (e, st) {
      _reporter.report('Pokemon - Detail', e, st);
      return const Failed(UnknownFailure());
    }
  }

  bool _isFresh(CachedDetail cached) =>
      _now().difference(cached.cachedAt) < AppConfig.cacheTtl;

  /// Persisting is best-effort: a cache write failure must not hide fresh data.
  Future<void> _saveQuietly(Future<void> Function() save) async {
    try {
      await save();
    } on AppException catch (e, st) {
      _reporter.report('Pokemon - cache write', e, st);
    }
  }
}
