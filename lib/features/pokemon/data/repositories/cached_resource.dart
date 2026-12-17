import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/config/app_config.dart';
import 'package:pokedex_app/core/error/exception_mapper.dart';
import 'package:pokedex_app/core/error/exceptions.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/core/error/result.dart';
import 'package:pokedex_app/core/observability/error_reporter.dart';
import 'package:pokedex_app/features/pokemon/data/datasources/json_cache_data_source.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/fetched.dart';

/// Cache policy shared by every resource read whole: serve a fresh cached
/// copy, otherwise go to the network and fall back to the stale copy when it
/// fails. A 404 is never masked by old data.
@lazySingleton
class CachedResource {
  new(this._cache, this._reporter) : _now = DateTime.now;

  @visibleForTesting
  new withClock(this._cache, this._reporter, this._now);

  static const _readTimeout = Duration(seconds: 3);

  final JsonCacheDataSource _cache;
  final ErrorReporter _reporter;
  final DateTime Function() _now;

  Future<Result<Fetched<T>>> load<T>({
    required String key,
    required String context,
    required Future<T> Function() fetch,
    required String Function(T value) encode,
    required T Function(String json) decode,
  }) async {
    final cached = await _readCached(key, context, decode);

    if (cached != null && _isFresh(cached.cachedAt)) {
      return Success(Fetched(cached.value));
    }

    try {
      final value = await fetch();
      unawaited(_write(key, context, () => encode(value)));
      return Success(Fetched(value));
    } on AppException catch (e, st) {
      _reporter.report(context, e, st);
      if (cached != null && e is! NotFoundException) {
        return Success(Fetched(cached.value, isFromCache: true));
      }
      return Failed(failureFromException(e));
    } on Object catch (e, st) {
      _reporter.report(context, e, st);
      return const Failed(UnknownFailure());
    }
  }

  Future<({T value, DateTime cachedAt})?> _readCached<T>(
    String key,
    String context,
    T Function(String json) decode,
  ) async {
    try {
      final entry = await _cache.read(key).timeout(_readTimeout);
      if (entry == null) return null;
      return (value: decode(entry.json), cachedAt: entry.cachedAt);
    } on Object catch (e, st) {
      // A corrupt or unreadable entry is just a miss.
      _reporter.report('$context cache', e, st);
      return null;
    }
  }

  Future<void> _write(
    String key,
    String context,
    String Function() encode,
  ) async {
    try {
      await _cache.write(key, encode());
    } on Object catch (e, st) {
      _reporter.report('$context cache write', e, st);
    }
  }

  bool _isFresh(DateTime cachedAt) =>
      _now().difference(cachedAt) < AppConfig.cacheTtl;
}
