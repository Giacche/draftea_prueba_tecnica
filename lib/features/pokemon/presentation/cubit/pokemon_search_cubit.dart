import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/domain/pokemon_filter.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_catalog.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_ids_by_type.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/watch_favorites.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_search_state.dart';

/// Search by name or number plus type and favorites filters. It works on the
/// whole catalog, downloaded once and cached, so it also works offline.
@lazySingleton
class PokemonSearchCubit extends Cubit<PokemonSearchState> {
  new(this._getCatalog, this._getIdsByType, this._watchFavorites)
    : super(const PokemonSearchState()) {
    _subscription = _watchFavorites().listen((items) {
      _favorites = items;
      if (state.favoritesOnly) unawaited(_recompute());
    });
  }

  final GetPokemonCatalog _getCatalog;
  final GetPokemonIdsByType _getIdsByType;
  final WatchFavorites _watchFavorites;
  late final StreamSubscription<List<PokemonSummary>> _subscription;

  List<PokemonSummary>? _catalog;
  var _favorites = <PokemonSummary>[];
  final _typeIds = <String, Set<int>>{};
  var _catalogFromCache = false;

  /// Lets a slow request be ignored when a newer filter has been applied.
  var _generation = 0;

  Future<void> setQuery(String query) async {
    emit(state.copyWith(query: query));
    await _recompute();
  }

  /// Selecting the active type again clears it. Type and favorites are
  /// mutually exclusive; the text query combines with either.
  Future<void> selectType(String? type) async {
    // Filter chips are a single choice: picking a type drops favorites.
    emit(
      state.copyWith(
        type: state.type == type ? null : type,
        favoritesOnly: false,
      ),
    );
    await _recompute();
  }

  Future<void> toggleFavoritesOnly() async {
    emit(state.copyWith(favoritesOnly: !state.favoritesOnly, type: null));
    await _recompute();
  }

  Future<void> clear() async {
    emit(const PokemonSearchState());
    await _recompute();
  }

  Future<void> retry() => _recompute();

  Future<void> _recompute() async {
    final generation = ++_generation;
    if (!state.isActive) {
      _emit(state.copyWith(status: PokemonSearchStatus.idle, results: []));
      return;
    }

    final needsCatalog = !state.favoritesOnly && _catalog == null;
    final type = state.type;
    final needsType = type != null && !_typeIds.containsKey(type);
    if (needsCatalog || needsType) {
      _emit(state.copyWith(status: PokemonSearchStatus.loading, failure: null));
    }

    if (needsCatalog) {
      final failure = await _loadCatalog();
      if (generation != _generation) return;
      if (failure != null) return _fail(failure);
    }
    if (needsType) {
      final failure = await _loadType(type);
      if (generation != _generation) return;
      if (failure != null) return _fail(failure);
    }

    final source = state.favoritesOnly ? _favorites : _catalog!;
    _emit(
      state.copyWith(
        status: PokemonSearchStatus.ready,
        failure: null,
        isFromCache: !state.favoritesOnly && _catalogFromCache,
        results: PokemonFilter.apply(
          source,
          query: state.query,
          ids: type == null ? null : _typeIds[type],
        ),
      ),
    );
  }

  Future<Failure?> _loadCatalog() async {
    final result = await _getCatalog();
    final fetched = result.valueOrNull;
    if (fetched == null) return result.failureOrNull;
    _catalog = fetched.data;
    _catalogFromCache = fetched.isFromCache;
    return null;
  }

  Future<Failure?> _loadType(String type) async {
    final result = await _getIdsByType(type);
    final fetched = result.valueOrNull;
    if (fetched == null) return result.failureOrNull;
    _typeIds[type] = fetched.data;
    return null;
  }

  void _fail(Failure failure) => _emit(
    state.copyWith(
      status: PokemonSearchStatus.failure,
      failure: failure,
      results: [],
    ),
  );

  void _emit(PokemonSearchState next) {
    if (!isClosed) emit(next);
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    await super.close();
  }
}
