import 'package:dio/dio.dart';
import 'package:pokedex_app/core/error/exceptions.dart';

/// Runs [request] and converts every transport/parsing error into an
/// [AppException] so [DioException] never leaves the data layer.
Future<T> guardDio<T>(Future<T> Function() request) async {
  try {
    return await request();
  } on DioException catch (e) {
    throw mapDioException(e);
  } on AppException {
    rethrow;
  } on Object catch (e) {
    if (e is FormatException || e is TypeError || e is ArgumentError) {
      throw ParsingException(e.toString());
    }
    rethrow;
  }
}

AppException mapDioException(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
    case DioExceptionType.connectionError:
      return NetworkException(e.message ?? 'Network error');
    case DioExceptionType.badResponse:
      final status = e.response?.statusCode;
      if (status == 404) return const NotFoundException();
      return ServerException(status);
    case DioExceptionType.cancel:
      return const NetworkException('Request cancelled');
    case DioExceptionType.badCertificate:
    case DioExceptionType.unknown:
      // `unknown` wraps SocketException and friends on mobile.
      return NetworkException(e.message ?? 'Network error');
  }
}
