import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_detail.dart';

part 'pokemon_detail_state.freezed.dart';

@freezed
sealed class PokemonDetailState with _$PokemonDetailState {
  const factory PokemonDetailState.loading() = PokemonDetailLoading;

  const factory PokemonDetailState.success({
    required PokemonDetail detail,
    @Default(false) bool isFromCache,
  }) = PokemonDetailSuccess;

  const factory PokemonDetailState.failure(Failure failure) =
      PokemonDetailFailure;
}
