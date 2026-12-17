import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';

part 'pokemon_search_state.freezed.dart';

enum PokemonSearchStatus { idle, loading, ready, failure }

@freezed
abstract class PokemonSearchState with _$PokemonSearchState {
  const factory({
    @Default('') String query,
    String? type,
    @Default(false) bool favoritesOnly,
    @Default(PokemonSearchStatus.idle) PokemonSearchStatus status,
    @Default([]) List<PokemonSummary> results,
    @Default(false) bool isFromCache,
    Failure? failure,
  }) = _PokemonSearchState;

  // freezed needs the private constructor spelled with the class name.
  // ignore: unnecessary_type_name_in_constructor
  const PokemonSearchState._();

  /// When false the screen shows the regular paginated list.
  bool get isActive => query.trim().isNotEmpty || type != null || favoritesOnly;
}
