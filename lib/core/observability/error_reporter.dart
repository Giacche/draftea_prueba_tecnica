import 'dart:developer' as developer;

import 'package:injectable/injectable.dart';

/// Single place where handled and unhandled errors are reported.
abstract interface class ErrorReporter {
  void report(String context, Object error, [StackTrace? stackTrace]);
}

@LazySingleton(as: ErrorReporter)
class DeveloperLogErrorReporter implements ErrorReporter {
  @override
  void report(String context, Object error, [StackTrace? stackTrace]) {
    developer.log(
      context,
      name: 'pokedex',
      error: error,
      stackTrace: stackTrace,
      level: 1000,
    );
  }
}
