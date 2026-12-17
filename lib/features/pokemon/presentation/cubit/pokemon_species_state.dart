import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pokedex_app/core/error/failures.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_species.dart';

part 'pokemon_species_state.freezed.dart';

@freezed
sealed class PokemonSpeciesState with _$PokemonSpeciesState {
  const factory loading() = PokemonSpeciesLoading;

  const factory success({
    required PokemonSpecies species,
    @Default(false) bool isFromCache,
  }) = PokemonSpeciesSuccess;

  const factory failure(Failure failure) = PokemonSpeciesFailure;
}
