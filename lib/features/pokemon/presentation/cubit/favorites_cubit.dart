import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/toggle_favorite.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/watch_favorites.dart';

/// Favorites as a list, plus a quick membership check for the hearts.
class FavoritesState extends Equatable {
  const new([this.items = const []]);

  final List<PokemonSummary> items;

  Set<int> get ids => {for (final p in items) p.id};

  bool contains(int id) => items.any((p) => p.id == id);

  @override
  List<Object?> get props => [items];
}

@lazySingleton
class FavoritesCubit extends Cubit<FavoritesState> {
  new(this._watch, this._toggle) : super(const FavoritesState()) {
    _subscription = _watch().listen((items) {
      if (!isClosed) emit(FavoritesState(items));
    });
  }

  final WatchFavorites _watch;
  final ToggleFavorite _toggle;
  late final StreamSubscription<List<PokemonSummary>> _subscription;

  Future<void> toggle(PokemonSummary pokemon) => _toggle(pokemon);

  @override
  Future<void> close() async {
    await _subscription.cancel();
    await super.close();
  }
}
