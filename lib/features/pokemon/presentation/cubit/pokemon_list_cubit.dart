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

  /// When the connection comes back, heals whatever the outage left behind:
  /// a failed first page, a failed next page or data served from the cache.
  void _watchConnection(ConnectivityService connectivity) {
    _connection = connectivity.onlineChanges.listen((online) {
      if (!online) return;
      if (state.status == PokemonListStatus.failure) {
        unawaited(retry());
      } else if (state.isFromCache || state.loadMoreFailure != null) {
        unawaited(refresh());
      }
    });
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
    _emit(state.copyWith(isRefreshing: true, loadMoreFailure: null));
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
          _emit(state.copyWith(isRefreshing: false, loadMoreFailure: failure)),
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
          isFromCache: fetched.isFromCache,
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
