import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/core/error/exceptions.dart';
import 'package:pokedex_app/core/network/dio_guard.dart';

DioException _dioError(DioExceptionType type, {int? status}) {
  final options = RequestOptions(path: '/x');
  return DioException(
    requestOptions: options,
    type: type,
    response: status == null
        ? null
        : Response<dynamic>(requestOptions: options, statusCode: status),
  );
}

void main() {
  group('guardDio', () {
    test('returns the value on success', () async {
      expect(await guardDio(() async => 1), 1);
    });

    test('maps timeouts and connection errors to NetworkException', () {
      for (final type in [
        DioExceptionType.connectionTimeout,
        DioExceptionType.receiveTimeout,
        DioExceptionType.connectionError,
        DioExceptionType.unknown,
      ]) {
        expect(
          () => guardDio<void>(() async => throw _dioError(type)),
          throwsA(isA<NetworkException>()),
          reason: '$type',
        );
      }
    });

    test('maps 404 to NotFoundException', () {
      expect(
        () => guardDio<void>(
          () async =>
              throw _dioError(DioExceptionType.badResponse, status: 404),
        ),
        throwsA(isA<NotFoundException>()),
      );
    });

    test('maps other statuses to ServerException with the code', () {
      expect(
        () => guardDio<void>(
          () async =>
              throw _dioError(DioExceptionType.badResponse, status: 500),
        ),
        throwsA(
          isA<ServerException>().having((e) => e.statusCode, 'status', 500),
        ),
      );
    });

    test('maps malformed payloads to ParsingException', () {
      expect(
        () => guardDio<void>(() async => throw const FormatException('bad')),
        throwsA(isA<ParsingException>()),
      );
    });
  });
}
