import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

const _startKey = 'http_log_start';

/// Prints every request and its full response (pretty JSON) to the debug
/// console. Meant for debug builds only.
class HttpLogInterceptor extends Interceptor {
  new({this.logBody = true, void Function(String)? log})
    : _log = log ?? _defaultLog;

  final bool logBody;
  final void Function(String message) _log;

  /// Plain stdout, not `dart:developer`: it is captured from the first
  /// request on, even before a debugger attaches. Big bodies are emitted in
  /// chunks so platform logs (e.g. logcat) do not truncate them.
  static void _defaultLog(String message) {
    const maxChunk = 3000;
    final chunk = StringBuffer();
    for (final line in message.split('\n')) {
      if (chunk.length + line.length + 1 > maxChunk && chunk.isNotEmpty) {
        debugPrintSynchronously(chunk.toString());
        chunk.clear();
      }
      if (chunk.isNotEmpty) chunk.write('\n');
      chunk.write(line);
    }
    if (chunk.isNotEmpty) debugPrintSynchronously(chunk.toString());
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra[_startKey] = DateTime.now().millisecondsSinceEpoch;
    _log('--> ${options.method} ${options.uri}');
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    final buffer = StringBuffer()
      ..writeln(
        '<-- ${response.statusCode} ${response.requestOptions.method} '
        '${response.requestOptions.uri} (${_elapsed(response.requestOptions)})',
      );
    if (logBody) buffer.write(_pretty(response.data));
    _log(buffer.toString());
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final buffer = StringBuffer()
      ..writeln(
        '<-- ERROR ${err.type.name} ${err.requestOptions.method} '
        '${err.requestOptions.uri} (${_elapsed(err.requestOptions)})',
      );
    if (err.response != null) {
      buffer.writeln('status: ${err.response?.statusCode}');
      if (logBody) buffer.write(_pretty(err.response?.data));
    } else {
      buffer.write(err.message ?? err.error);
    }
    _log(buffer.toString());
    handler.next(err);
  }

  String _elapsed(RequestOptions options) {
    final start = options.extra[_startKey] as int?;
    if (start == null) return '-';
    return '${DateTime.now().millisecondsSinceEpoch - start} ms';
  }

  String _pretty(Object? data) {
    if (data == null) return '';
    try {
      return const JsonEncoder.withIndent('  ').convert(data);
    } on Object {
      // Not JSON-encodable (e.g. a plain string): show it as is.
      return data.toString();
    }
  }
}
