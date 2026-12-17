import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:pokedex_app/core/di/injection.dart';
import 'package:pokedex_app/core/observability/app_bloc_observer.dart';
import 'package:pokedex_app/core/observability/error_reporter.dart';
import 'package:pokedex_app/features/settings/presentation/theme_cubit.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();
  configureDependencies();

  final reporter = getIt<ErrorReporter>();
  Bloc.observer = AppBlocObserver(reporter);
  FlutterError.onError = (details) {
    reporter.report('Flutter error', details.exception, details.stack);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    reporter.report('Uncaught error', error, stack);
    return true;
  };

  // Before the first frame, so a saved theme never flashes the wrong one.
  await getIt<ThemeCubit>().load();
}
