import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_state.dart';

/// Cubit whose state is set by the test; records the calls it receives.
class FakePokemonListCubit extends Cubit<PokemonListState>
    implements PokemonListCubit {
  FakePokemonListCubit([super.initialState = const PokemonListState()]);

  final calls = <String>[];

  @override
  Future<void> load() async => calls.add('load');

  @override
  Future<void> retry() async => calls.add('retry');

  @override
  Future<void> refresh() async => calls.add('refresh');

  @override
  Future<void> loadMore() async => calls.add('loadMore');
}

class FakePokemonDetailCubit extends Cubit<PokemonDetailState>
    implements PokemonDetailCubit {
  FakePokemonDetailCubit(super.initialState);

  final loaded = <int>[];

  @override
  Future<void> load(int id) async => loaded.add(id);
}
