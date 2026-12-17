import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_species.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_species_state.dart';

/// Loads the species text and evolution line independently of the detail, so
/// a failure here never hides the stats.
@injectable
class PokemonSpeciesCubit extends Cubit<PokemonSpeciesState> {
  new(this._getSpecies) : super(const PokemonSpeciesState.loading());

  final GetPokemonSpecies _getSpecies;

  Future<void> load(int id) async {
    _emit(const PokemonSpeciesState.loading());
    final result = await _getSpecies(id);
    _emit(
      result.when(
        success: (fetched) => PokemonSpeciesState.success(
          species: fetched.data,
          isFromCache: fetched.isFromCache,
        ),
        failure: PokemonSpeciesState.failure,
      ),
    );
  }

  void _emit(PokemonSpeciesState next) {
    if (!isClosed) emit(next);
  }
}
