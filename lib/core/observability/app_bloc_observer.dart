import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex_app/core/observability/error_reporter.dart';

class AppBlocObserver extends BlocObserver {
  AppBlocObserver(this._reporter);

  final ErrorReporter _reporter;

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    _reporter.report('${bloc.runtimeType} error', error, stackTrace);
    super.onError(bloc, error, stackTrace);
  }
}
