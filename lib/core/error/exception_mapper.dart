import 'package:pokedex_app/core/error/exceptions.dart';
import 'package:pokedex_app/core/error/failures.dart';

Failure failureFromException(AppException exception) {
  return switch (exception) {
    NetworkException() => const NetworkFailure(),
    ServerException(:final statusCode) => ServerFailure(statusCode: statusCode),
    NotFoundException() => const NotFoundFailure(),
    CacheException() => const CacheFailure(),
    ParsingException() => const UnknownFailure(),
  };
}
