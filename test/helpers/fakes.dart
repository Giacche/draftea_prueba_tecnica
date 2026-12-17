import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/features/pokemon/domain/entities/pokemon_summary.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/favorites_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_search_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_search_state.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_species_cubit.dart';
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_species_state.dart';
import 'package:pokedex_app/features/settings/domain/app_theme_mode.dart';
import 'package:pokedex_app/features/settings/presentation/theme_cubit.dart';

/// Cubit whose state is set by the test; records the calls it receives.
class FakePokemonListCubit extends Cubit<PokemonListState>
    implements PokemonListCubit {
  new([super.initialState = const PokemonListState()]);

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
  new(super.initialState);

  final loaded = <int>[];

  @override
  Future<void> load(int id) async => loaded.add(id);
}

class FakeFavoritesCubit extends Cubit<FavoritesState>
    implements FavoritesCubit {
  new([super.initialState = const FavoritesState()]);

  final toggled = <PokemonSummary>[];

  @override
  Future<void> toggle(PokemonSummary pokemon) async => toggled.add(pokemon);
}

class FakePokemonSearchCubit extends Cubit<PokemonSearchState>
    implements PokemonSearchCubit {
  new([super.initialState = const PokemonSearchState()]);

  final calls = <String>[];

  @override
  Duration debounce = Duration.zero;

  @override
  Future<void> setQuery(String query) async => calls.add('query:$query');

  @override
  Future<void> selectType(String? type) async => calls.add('type:$type');

  @override
  Future<void> toggleFavoritesOnly() async => calls.add('favorites');

  @override
  Future<void> clear() async => calls.add('clear');

  @override
  Future<void> retry() async => calls.add('retry');
}

class FakePokemonSpeciesCubit extends Cubit<PokemonSpeciesState>
    implements PokemonSpeciesCubit {
  new([super.initialState = const PokemonSpeciesState.loading()]);

  final loaded = <int>[];

  @override
  Future<void> load(int id) async => loaded.add(id);
}

class FakeThemeCubit extends Cubit<AppThemeMode> implements ThemeCubit {
  new([super.initialState = AppThemeMode.system]);

  final selected = <AppThemeMode>[];

  @override
  Future<void> load() async {}

  @override
  Future<void> select(AppThemeMode mode) async {
    selected.add(mode);
    emit(mode);
  }
}
