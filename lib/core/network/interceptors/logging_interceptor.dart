import 'dart:developer' as developer;

import 'package:dio/dio.dart';

/// Logs HTTP traffic with credentials masked.
class LoggingInterceptor extends Interceptor {
  LoggingInterceptor({void Function(String line)? logger})
      : _log = logger ?? developer.log;

  static const _mask = '***';
  static final _sensitiveKey = RegExp(
    'authorization|cookie|password|token|secret|otp|api[-_]?key',
    caseSensitive: false,
  );

  final void Function(String line) _log;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _log('--> ${options.method} ${_redactUri(options.uri)}');
    _log('Headers: ${_redact(options.headers)}');
    if (options.data != null) {
      _log('Body: ${_redact(options.data)}');
    }
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    _log(
      '<-- ${response.statusCode} ${_redactUri(response.requestOptions.uri)}',
    );
    _log('Response: ${_redact(response.data)}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _log(
      'ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}',
    );
    handler.next(err);
  }

  Object? _redact(Object? value) {
    return switch (value) {
      final Map<dynamic, dynamic> map => {
          for (final MapEntry(:key, :value) in map.entries)
            key: _sensitiveKey.hasMatch('$key') ? _mask : _redact(value),
        },
      final List<dynamic> list => list.map(_redact).toList(),
      null || num() || bool() || String() => value,
      // Models, form data and streams may carry credentials.
      _ => '<${value.runtimeType}>',
    };
  }

  Uri _redactUri(Uri uri) {
    if (!uri.hasQuery) return uri;
    return uri.replace(
      queryParameters: {
        for (final MapEntry(:key, :value) in uri.queryParametersAll.entries)
          key: _sensitiveKey.hasMatch(key) ? _mask : value,
      },
    );
  }
}
