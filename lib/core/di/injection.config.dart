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
import 'package:pokedex_app/core/observability/error_reporter.dart' as _i517;
import 'package:pokedex_app/features/pokemon/data/datasources/pokemon_local_data_source.dart'
    as _i623;
import 'package:pokedex_app/features/pokemon/data/datasources/pokemon_remote_data_source.dart'
    as _i775;
import 'package:pokedex_app/features/pokemon/data/repositories/pokemon_repository_impl.dart'
    as _i255;
import 'package:pokedex_app/features/pokemon/domain/pokemon_repository.dart'
    as _i214;
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_detail.dart'
    as _i951;
import 'package:pokedex_app/features/pokemon/domain/usecases/get_pokemon_page.dart'
    as _i374;
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_detail_cubit.dart'
    as _i817;
import 'package:pokedex_app/features/pokemon/presentation/cubit/pokemon_list_cubit.dart'
    as _i573;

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
    gh.lazySingleton<_i775.PokemonRemoteDataSource>(
      () => _i775.PokemonRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i623.PokemonLocalDataSource>(
      () => _i623.PokemonLocalDataSourceImpl(gh<_i733.AppDatabase>()),
    );
    gh.lazySingleton<_i214.PokemonRepository>(
      () => _i255.PokemonRepositoryImpl(
        gh<_i775.PokemonRemoteDataSource>(),
        gh<_i623.PokemonLocalDataSource>(),
        gh<_i517.ErrorReporter>(),
      ),
    );
    gh.lazySingleton<_i951.GetPokemonDetail>(
      () => _i951.GetPokemonDetail(gh<_i214.PokemonRepository>()),
    );
    gh.lazySingleton<_i374.GetPokemonPage>(
      () => _i374.GetPokemonPage(gh<_i214.PokemonRepository>()),
    );
    gh.lazySingleton<_i573.PokemonListCubit>(
      () => _i573.PokemonListCubit(gh<_i374.GetPokemonPage>()),
    );
    gh.factory<_i817.PokemonDetailCubit>(
      () => _i817.PokemonDetailCubit(gh<_i951.GetPokemonDetail>()),
    );
    return this;
  }
}

class _$CoreModule extends _i745.CoreModule {}
