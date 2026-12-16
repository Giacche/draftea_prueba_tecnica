import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex_app/core/error/exceptions.dart';
import 'package:pokedex_app/features/pokemon/data/datasources/pokemon_remote_data_source.dart';

import '../../../../helpers/pokemon_mocks.dart';

class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this._respond);

  final ResponseBody Function(RequestOptions options) _respond;
  RequestOptions? last;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    last = options;
    return _respond(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _json(Object body, {int status = 200}) => ResponseBody.fromString(
  jsonEncode(body),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

void main() {
  PokemonRemoteDataSourceImpl build(_FakeAdapter adapter) {
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test'))
      ..httpClientAdapter = adapter;
    return PokemonRemoteDataSourceImpl(dio);
  }

  test('fetchPage sends limit and offset and parses the list', () async {
    final adapter = _FakeAdapter((_) => _json(listJson));

    final dto = await build(adapter).fetchPage(offset: 40, limit: 20);

    expect(adapter.last!.path, '/pokemon');
    expect(adapter.last!.queryParameters, {'limit': 20, 'offset': 40});
    expect(dto.results, hasLength(2));
  });

  test('fetchDetail requests the pokemon by id', () async {
    final adapter = _FakeAdapter((_) => _json(detailJson));

    final dto = await build(adapter).fetchDetail(25);

    expect(adapter.last!.path, '/pokemon/25/');
    expect(dto.name, 'pikachu');
  });

  test('maps a 404 to NotFoundException', () {
    final adapter = _FakeAdapter((_) => _json({}, status: 404));

    expect(
      build(adapter).fetchDetail(99999),
      throwsA(isA<NotFoundException>()),
    );
  });

  test('maps a 500 to ServerException', () {
    final adapter = _FakeAdapter((_) => _json({}, status: 500));

    expect(
      build(adapter).fetchPage(offset: 0, limit: 20),
      throwsA(isA<ServerException>()),
    );
  });

  test('maps an unexpected payload to ParsingException', () {
    final adapter = _FakeAdapter((_) => _json({'unexpected': true}));

    expect(
      build(adapter).fetchPage(offset: 0, limit: 20),
      throwsA(isA<ParsingException>()),
    );
  });
}
