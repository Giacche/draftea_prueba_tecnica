// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:pokedex_app/core/database/app_database.dart' as _i733;
import 'package:pokedex_app/core/di/injection.dart' as _i745;
import 'package:pokedex_app/core/network/connectivity_service.dart' as _i898;
import 'package:pokedex_app/core/observability/error_reporter.dart' as _i517;
import 'package:pokedex_app/features/pokemon/data/datasources/favorites_local_data_source.dart'
    as _i243;
import 'package:pokedex_app/features/pokemon/data/datasources/json_cache_data_source.dart'
    as _i385;
import 'package:pokedex_app/features/pokemon/data/datasources/pokemon_local_data_source.dart'
    as _i623;
import 'package:pokedex_app/features/pokemon/data/datasources/pokemon_remote_data_source.dart'
    as _i775;
import 'package:pokedex_app/features/pokemon/data/repositories/cached_resource.dart'
    as _i383;
import 'package:pokedex_app/features/pokemon/data/repositories/favorites_repository_impl.dart'
    as _i751;
import 'package:pokedex_app/features/pokemon/data/repositories/pokemon_insights_repository_impl.dart'
    as _i35;
import 'package:pokedex_app/features/pokemon/data/repositories/pokemon_repository_impl.dart'
    as _i255;
import 'package:pokedex_app/features/pokemon/domain/favorites_repository.dart'
    as _i451;
import 'package:pokedex_app/features/pokemon/domain/pokemon_insights_repository.dart'
    as _i221;
import 'package:pokedex_app/features/pokemon/domain/pokemon_repository.dart'
    as _i214;
import 'package:pokedex_app/features/pokemon/domain/usecases/get_downloaded_pokemon.dart'
    as _i956;
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_detail.dart'
    as _i951;
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_ids_by_type.dart'
    as _i31;
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_page.dart'
    as _i374;
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_species.dart'
    as _i322;
import 'package:pokedex_app/features/pokemon/domain/usecases/toggle_favorite.dart'
    as _i171;
import 'package:pokedex_app/features/pokemon/domain/usecases/watch_favorites.dart'
    as _i798;
import 'package:pokedex_app/features/pokemon/presentation/cubit/favorites_cubit.dart'
    as _i630;
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_cubit.dart'
    as _i817;
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_cubit.dart'
    as _i573;
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_search_cubit.dart'
    as _i734;
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_species_cubit.dart'
    as _i825;
import 'package:pokedex_app/features/settings/data/settings_local_data_source.dart'
    as _i289;
import 'package:pokedex_app/features/settings/data/settings_repository_impl.dart'
    as _i118;
import 'package:pokedex_app/features/settings/domain/settings_repository.dart'
    as _i669;
import 'package:pokedex_app/features/settings/presentation/theme_cubit.dart'
    as _i894;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final coreModule = _$CoreModule();
    gh.lazySingleton<_i361.Dio>(() => coreModule.dio);
    gh.lazySingleton<_i733.AppDatabase>(() => coreModule.database);
    gh.lazySingleton<_i517.ErrorReporter>(
      () => _i517.DeveloperLogErrorReporter(),
    );
    gh.lazySingleton<_i898.ConnectivityService>(
      () => _i898.ConnectivityPlusService(),
    );
    gh.lazySingleton<_i775.PokemonRemoteDataSource>(
      () => _i775.PokemonRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i289.SettingsLocalDataSource>(
      () => _i289.SettingsLocalDataSourceImpl(gh<_i733.AppDatabase>()),
    );
    gh.lazySingleton<_i669.SettingsRepository>(
      () => _i118.SettingsRepositoryImpl(
        gh<_i289.SettingsLocalDataSource>(),
        gh<_i517.ErrorReporter>(),
      ),
    );
    gh.lazySingleton<_i243.FavoritesLocalDataSource>(
      () => _i243.FavoritesLocalDataSourceImpl(gh<_i733.AppDatabase>()),
    );
    gh.lazySingleton<_i385.JsonCacheDataSource>(
      () => _i385.JsonCacheDataSourceImpl(gh<_i733.AppDatabase>()),
    );
    gh.lazySingleton<_i894.ThemeCubit>(
      () => _i894.ThemeCubit(gh<_i669.SettingsRepository>()),
    );
    gh.lazySingleton<_i623.PokemonLocalDataSource>(
      () => _i623.PokemonLocalDataSourceImpl(gh<_i733.AppDatabase>()),
    );
    gh.lazySingleton<_i383.CachedResource>(
      () => _i383.CachedResource(
        gh<_i385.JsonCacheDataSource>(),
        gh<_i517.ErrorReporter>(),
      ),
    );
    gh.lazySingleton<_i451.FavoritesRepository>(
      () => _i751.FavoritesRepositoryImpl(
        gh<_i243.FavoritesLocalDataSource>(),
        gh<_i517.ErrorReporter>(),
      ),
    );
    gh.lazySingleton<_i214.PokemonRepository>(
      () => _i255.PokemonRepositoryImpl(
        gh<_i775.PokemonRemoteDataSource>(),
        gh<_i623.PokemonLocalDataSource>(),
        gh<_i517.ErrorReporter>(),
      ),
    );
    gh.lazySingleton<_i221.PokemonInsightsRepository>(
      () => _i35.PokemonInsightsRepositoryImpl(
        gh<_i775.PokemonRemoteDataSource>(),
        gh<_i383.CachedResource>(),
      ),
    );
    gh.factory<_i171.ToggleFavorite>(
      () => _i171.ToggleFavorite(gh<_i451.FavoritesRepository>()),
    );
    gh.factory<_i798.WatchFavorites>(
      () => _i798.WatchFavorites(gh<_i451.FavoritesRepository>()),
    );
    gh.lazySingleton<_i630.FavoritesCubit>(
      () => _i630.FavoritesCubit(
        gh<_i798.WatchFavorites>(),
        gh<_i171.ToggleFavorite>(),
      ),
    );
    gh.factory<_i31.GetPokemonIdsByType>(
      () => _i31.GetPokemonIdsByType(gh<_i221.PokemonInsightsRepository>()),
    );
    gh.factory<_i322.GetPokemonSpecies>(
      () => _i322.GetPokemonSpecies(gh<_i221.PokemonInsightsRepository>()),
    );
    gh.factory<_i956.GetDownloadedPokemon>(
      () => _i956.GetDownloadedPokemon(gh<_i214.PokemonRepository>()),
    );
    gh.lazySingleton<_i951.GetPokemonDetail>(
      () => _i951.GetPokemonDetail(gh<_i214.PokemonRepository>()),
    );
    gh.lazySingleton<_i374.GetPokemonPage>(
      () => _i374.GetPokemonPage(gh<_i214.PokemonRepository>()),
    );
    gh.factory<_i825.PokemonSpeciesCubit>(
      () => _i825.PokemonSpeciesCubit(gh<_i322.GetPokemonSpecies>()),
    );
    gh.lazySingleton<_i573.PokemonListCubit>(
      () => _i573.PokemonListCubit(
        gh<_i374.GetPokemonPage>(),
        gh<_i898.ConnectivityService>(),
      ),
    );
    gh.lazySingleton<_i734.PokemonSearchCubit>(
      () => _i734.PokemonSearchCubit(
        gh<_i956.GetDownloadedPokemon>(),
        gh<_i31.GetPokemonIdsByType>(),
        gh<_i798.WatchFavorites>(),
      ),
    );
    gh.factory<_i817.PokemonDetailCubit>(
      () => _i817.PokemonDetailCubit(gh<_i951.GetPokemonDetail>()),
    );
    return this;
  }
}

class _$CoreModule extends _i745.CoreModule {}
