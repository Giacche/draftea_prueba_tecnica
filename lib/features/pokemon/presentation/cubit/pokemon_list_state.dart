import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';

part 'pokemon_list_state.freezed.dart';

enum PokemonListStatus { initial, loading, success, failure }

@freezed
abstract class PokemonListState with _$PokemonListState {
  const factory({
    @Default(PokemonListStatus.initial) PokemonListStatus status,
    @Default([]) List<PokemonSummary> items,
    @Default(false) bool hasMore,
    @Default(false) bool isLoadingMore,

    /// True while the first page is requested again (pull to refresh or the
    /// offline banner retry). The previous items are kept in the state.
    @Default(false) bool isRefreshing,

    /// True when the last page came from the local cache (offline).
    @Default(false) bool isFromCache,

    /// Set when the first page failed and there is nothing to show.
    Failure? failure,

    /// Set when a later page failed; items are preserved and the footer
    /// offers to request that same page again.
    Failure? loadMoreFailure,

    /// Set when refreshing the first page failed; items are preserved and a
    /// notice offers to refresh again.
    Failure? refreshFailure,
  }) = _PokemonListState;
}
