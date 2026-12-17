import 'dart:developer' as developer;

import 'package:injectable/injectable.dart';
import 'package:pokedex_app/core/error/exceptions.dart';

/// Single place where handled and unhandled errors are reported.
abstract interface class ErrorReporter {
  void report(String context, Object error, [StackTrace? stackTrace]);
}

@LazySingleton(as: ErrorReporter)
class DeveloperLogErrorReporter implements ErrorReporter {
  @override
  void report(String context, Object error, [StackTrace? stackTrace]) {
    // Being offline is an expected state the repository already recovers
    // from, so it gets a one-line warning instead of a full stack trace.
    final expected = error is NetworkException;
    developer.log(
      context,
      name: 'pokedex',
      error: expected ? error.runtimeType : error,
      stackTrace: expected ? null : stackTrace,
      level: expected ? 900 : 1000,
    );
  }
}
