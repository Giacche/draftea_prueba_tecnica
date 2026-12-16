/// Errors raised by the data layer. They never cross the repository boundary.
sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => 'AppException: $message';
}

final class NetworkException extends AppException {
  const NetworkException([super.message = 'No connection']);
}

final class ServerException extends AppException {
  const ServerException(this.statusCode, [super.message = 'Server error']);

  final int? statusCode;
}

final class NotFoundException extends AppException {
  const NotFoundException([super.message = 'Not found']);
}

final class CacheException extends AppException {
  const CacheException([super.message = 'Cache error']);
}

final class ParsingException extends AppException {
  const ParsingException([super.message = 'Unexpected response format']);
}
