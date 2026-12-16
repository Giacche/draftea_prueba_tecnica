import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_detail.dart';

part 'pokemon_detail_state.freezed.dart';

@freezed
sealed class PokemonDetailState with _$PokemonDetailState {
  const factory loading() = PokemonDetailLoading;

  const factory success({
    required PokemonDetail detail,
    @Default(false) bool isFromCache,
  }) = PokemonDetailSuccess;

  const factory failure(Failure failure) = PokemonDetailFailure;
}
