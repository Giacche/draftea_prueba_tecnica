import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/core/network/http_log_interceptor.dart';

class _Adapter implements HttpClientAdapter {
  new(this.status, this.body);

  final int status;
  final Object body;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    jsonEncode(body),
    status,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}

void main() {
  late List<String> logs;

  Dio build({bool logBody = true, int status = 200}) {
    logs = [];
    return Dio(BaseOptions(baseUrl: 'https://api.test'))
      ..httpClientAdapter = _Adapter(status, {
        'name': 'pikachu',
        'types': ['electric'],
      })
      ..interceptors.add(HttpLogInterceptor(logBody: logBody, log: logs.add));
  }

  test('logs the request and the full pretty printed response', () async {
    await build().get<Map<String, dynamic>>('/pokemon/25/');

    expect(logs, hasLength(2));
    expect(logs.first, '--> GET https://api.test/pokemon/25/');
    expect(logs.last, contains('<-- 200 GET https://api.test/pokemon/25/'));
    expect(logs.last, contains('"name": "pikachu"'));
    expect(logs.last, contains('"electric"'));
  });

  test('omits the body when disabled', () async {
    await build(logBody: false).get<Map<String, dynamic>>('/pokemon/25/');

    expect(logs.last, isNot(contains('pikachu')));
  });

  test('logs failures with status and body', () async {
    final dio = build(status: 404);

    await expectLater(
      dio.get<Map<String, dynamic>>('/pokemon/0/'),
      throwsA(isA<DioException>()),
    );

    expect(logs.last, contains('<-- ERROR'));
    expect(logs.last, contains('status: 404'));
    expect(logs.last, contains('pikachu'));
  });
}
