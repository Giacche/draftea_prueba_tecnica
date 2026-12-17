import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/config/app_config.dart';
import 'package:pokedex_app/core/network/connectivity_service.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_page.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_state.dart';

@lazySingleton
class PokemonListCubit extends Cubit<PokemonListState> {
  new(this._getPage, ConnectivityService connectivity)
    : _minRefresh = AppConfig.minRefreshDuration,
      super(const PokemonListState()) {
    _watchConnection(connectivity);
  }

  @visibleForTesting
  new withMinRefresh(
    this._getPage,
    ConnectivityService connectivity,
    this._minRefresh,
  ) : super(const PokemonListState()) {
    _watchConnection(connectivity);
  }

  final GetPokemonPage _getPage;
  StreamSubscription<bool>? _connection;

  /// A refresh keeps its loading state at least this long, otherwise a fast
  /// response makes the skeleton flash for a couple of frames.
  final Duration _minRefresh;
  bool _busy = false;

  void _watchConnection(ConnectivityService connectivity) {
    _connection = connectivity.onlineChanges.listen((online) {
      if (online) unawaited(_recover());
    });
  }

  /// When the connection comes back, repeats only what the outage broke and
  /// never drops pages the user already loaded. Overlapping events are
  /// ignored while a request is running.
  Future<void> _recover() async {
    if (_busy) return;
    if (state.status == PokemonListStatus.failure) {
      await retry();
      return;
    }
    if (state.status != PokemonListStatus.success) return;

    final loaded = state.items.length;
    if (state.loadMoreFailure != null) {
      await loadMore();
      if (state.loadMoreFailure != null) return;
    }
    if (state.refreshFailure != null || state.isFromCache) {
      await _revalidate(upTo: loaded);
    }
  }

  /// Requests again the first [upTo] items page by page and swaps that range
  /// in place, so the content and the scroll position stay. Items past the
  /// range are kept. If any page fails or still comes from the cache, nothing
  /// changes.
  Future<void> _revalidate({required int upTo}) async {
    if (_busy || upTo <= 0) return;
    _busy = true;
    final fresh = <PokemonSummary>[];
    var hasMore = true;
    var complete = true;
    for (
      var offset = 0;
      offset < upTo && hasMore;
      offset += AppConfig.pageSize
    ) {
      final fetched = (await _getPage(
        offset: offset,
        limit: AppConfig.pageSize,
      )).valueOrNull;
      if (fetched == null || fetched.isFromCache) {
        complete = false;
        break;
      }
      fresh.addAll(fetched.data.items);
      hasMore = fetched.data.hasMore;
    }
    _busy = false;
    if (!complete) return;

    // When the server ends the catalog inside the range the old tail is stale.
    final items = hasMore
        ? _merge(fresh, state.items.skip(upTo).toList())
        : fresh;
    _emit(
      state.copyWith(
        items: items,
        hasMore: hasMore && (items.length == fresh.length || state.hasMore),
        isFromCache: false,
        isRefreshing: false,
        refreshFailure: null,
      ),
    );
  }

  /// Loads the first page. No-op once data was already requested.
  Future<void> load() async {
    if (state.status != PokemonListStatus.initial) return;
    await _loadFirstPage();
  }

  /// Discards the error state and requests the first page again.
  Future<void> retry() => _loadFirstPage();

  /// Re-requests the first page, keeping the current items on failure.
  Future<void> refresh() async {
    if (_busy) return;
    if (state.items.isEmpty) {
      await _loadFirstPage();
      return;
    }
    _busy = true;
    _emit(state.copyWith(isRefreshing: true, refreshFailure: null));
    final stopwatch = Stopwatch()..start();
    final result = await _getPage(offset: 0, limit: AppConfig.pageSize);
    final remaining = _minRefresh - stopwatch.elapsed;
    if (remaining > Duration.zero) await Future<void>.delayed(remaining);
    _busy = false;
    result.when(
      success: (fetched) => _emit(
        PokemonListState(
          status: PokemonListStatus.success,
          items: fetched.data.items,
          hasMore: fetched.data.hasMore,
          isFromCache: fetched.isFromCache,
        ),
      ),
      failure: (failure) =>
          _emit(state.copyWith(isRefreshing: false, refreshFailure: failure)),
    );
  }

  Future<void> loadMore() async {
    final canLoad =
        state.status == PokemonListStatus.success && state.hasMore && !_busy;
    if (!canLoad) return;

    _busy = true;
    _emit(state.copyWith(isLoadingMore: true, loadMoreFailure: null));
    final result = await _getPage(
      offset: state.items.length,
      limit: AppConfig.pageSize,
    );
    _busy = false;

    result.when(
      success: (fetched) => _emit(
        state.copyWith(
          items: _merge(state.items, fetched.data.items),
          hasMore: fetched.data.hasMore,
          isLoadingMore: false,
          // Earlier pages served from the cache stay flagged until they are
          // revalidated.
          isFromCache: fetched.isFromCache || state.isFromCache,
        ),
      ),
      failure: (failure) =>
          _emit(state.copyWith(isLoadingMore: false, loadMoreFailure: failure)),
    );
  }

  Future<void> _loadFirstPage() async {
    if (_busy) return;
    _busy = true;
    _emit(const PokemonListState(status: PokemonListStatus.loading));
    final result = await _getPage(offset: 0, limit: AppConfig.pageSize);
    _busy = false;

    result.when(
      success: (fetched) => _emit(
        PokemonListState(
          status: PokemonListStatus.success,
          items: fetched.data.items,
          hasMore: fetched.data.hasMore,
          isFromCache: fetched.isFromCache,
        ),
      ),
      failure: (failure) => _emit(
        PokemonListState(status: PokemonListStatus.failure, failure: failure),
      ),
    );
  }

  /// Appends [incoming] skipping ids that are already present.
  List<PokemonSummary> _merge(
    List<PokemonSummary> current,
    List<PokemonSummary> incoming,
  ) {
    final ids = current.map((e) => e.id).toSet();
    return [...current, ...incoming.where((e) => !ids.contains(e.id))];
  }

  void _emit(PokemonListState next) {
    if (!isClosed) emit(next);
  }

  @override
  Future<void> close() async {
    await _connection?.cancel();
    await super.close();
  }
}
