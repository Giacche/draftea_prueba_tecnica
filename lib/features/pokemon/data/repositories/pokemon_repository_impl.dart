import 'dart:async';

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
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/domain/pokemon_repository.dart';

/// Cache policy
/// - Pages: network-first. A successful response is written through to the
///   local store; if the remote fails, the same window is read back by global
///   position. The remote always wins over cached data.
/// - Details: cache-first while fresh (< [AppConfig.cacheTtl]); otherwise
///   network-first, falling back to the stale entry if the remote fails.
@LazySingleton(as: PokemonRepository)
class PokemonRepositoryImpl implements PokemonRepository {
  new(this._remote, this._local, this._reporter) : _now = DateTime.now;

  @visibleForTesting
  new withClock(this._remote, this._local, this._reporter, this._now);

  /// Persistence must never block the UI for long (e.g. a stuck web worker).
  static const _cacheReadTimeout = Duration(seconds: 3);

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
      unawaited(
        _saveQuietly(
          () => _local.savePage(
            offset: offset,
            items: items,
            totalCount: dto.count,
          ),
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
      return await _pageFromCache(offset: offset, limit: limit, remoteError: e);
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
      // One budget for the whole cache read, metadata included.
      final (cached, total) = await (() async {
        final items = await _local.getPage(offset: offset, limit: limit);
        if (items.isEmpty) return (items, null);
        return (items, await _local.getTotalCount());
      })().timeout(_cacheReadTimeout);
      if (cached.isEmpty) return Failed(failureFromException(remoteError));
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
    } on TimeoutException catch (e, st) {
      _reporter.report('Pokemon - List cache', e, st);
      return Failed(failureFromException(remoteError));
    }
  }

  @override
  Future<Result<Fetched<PokemonDetail>>> getDetail(int id) async {
    CachedDetail? cached;
    try {
      cached = await _local.getDetail(id).timeout(_cacheReadTimeout);
    } on AppException catch (e, st) {
      _reporter.report('Pokemon - Detail cache', e, st);
    } on TimeoutException catch (e, st) {
      _reporter.report('Pokemon - Detail cache', e, st);
    }

    if (cached != null && _isFresh(cached)) {
      return Success(Fetched(cached.detail));
    }

    try {
      final detail = (await _remote.fetchDetail(id)).toEntity();
      unawaited(_saveQuietly(() => _local.saveDetail(detail)));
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

  @override
  Future<Result<List<PokemonSummary>>> getDownloaded() async {
    try {
      return Success(await _local.getAll().timeout(_cacheReadTimeout));
    } on AppException catch (e, st) {
      _reporter.report('Pokemon - Downloaded', e, st);
      return Failed(failureFromException(e));
    } on TimeoutException catch (e, st) {
      _reporter.report('Pokemon - Downloaded', e, st);
      return const Failed(CacheFailure());
    }
  }

  bool _isFresh(CachedDetail cached) =>
      _now().difference(cached.cachedAt) < AppConfig.cacheTtl;

  /// Persisting is best-effort and off the critical path: fresh data is
  /// returned without waiting for the write, and a failure never hides it.
  Future<void> _saveQuietly(Future<void> Function() save) async {
    try {
      await save();
    } on AppException catch (e, st) {
      _reporter.report('Pokemon - cache write', e, st);
    }
  }
}
