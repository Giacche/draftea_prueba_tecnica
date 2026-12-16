import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:pokedex_app/core/di/injection.dart';
import 'package:pokedex_app/core/observability/app_bloc_observer.dart';
import 'package:pokedex_app/core/observability/error_reporter.dart';

void bootstrap() {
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
}
