import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_detail.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_state.dart';

@injectable
class PokemonDetailCubit extends Cubit<PokemonDetailState> {
  PokemonDetailCubit(this._getDetail)
    : super(const PokemonDetailState.loading());

  final GetPokemonDetail _getDetail;

  Future<void> load(int id) async {
    _emit(const PokemonDetailState.loading());
    final result = await _getDetail(id);
    _emit(
      result.when(
        success: (fetched) => PokemonDetailState.success(
          detail: fetched.data,
          isFromCache: fetched.isFromCache,
        ),
        failure: PokemonDetailState.failure,
      ),
    );
  }

  void _emit(PokemonDetailState next) {
    if (!isClosed) emit(next);
  }
}
