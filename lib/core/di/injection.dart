import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/database/app_database.dart';
import 'package:pokedex_app/core/di/injection.config.dart';
import 'package:pokedex_app/core/network/dio_factory.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit()
void configureDependencies() => getIt.init();

@module
abstract class CoreModule {
  @lazySingleton
  Dio get dio => createDio();

  @lazySingleton
  AppDatabase get database => AppDatabase();
}
