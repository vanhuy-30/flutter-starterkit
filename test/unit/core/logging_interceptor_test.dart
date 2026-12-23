import 'package:dio/dio.dart';
import 'package:flutter_starter_kit/core/network/interceptors/logging_interceptor.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('never writes credentials to the log', () {
    final lines = <String>[];
    final interceptor = LoggingInterceptor(logger: lines.add);
    final options = RequestOptions(
      baseUrl: 'https://api.test',
      path: '/login',
      method: 'POST',
      queryParameters: {'token': 'SECRET-query', 'page': 1},
      headers: {'Authorization': 'Bearer SECRET-header', 'X-Trace': 'trace-1'},
      data: {
        'email': 'a@b.c',
        'password': 'SECRET-body',
        'nested': [
          {'refresh_token': 'SECRET-nested'},
        ],
      },
    );

    interceptor.onRequest(options, RequestInterceptorHandler());
    interceptor.onResponse(
      Response<dynamic>(
        requestOptions: options,
        statusCode: 200,
        data: {'access_token': 'SECRET-response', 'name': 'Ann'},
      ),
      ResponseInterceptorHandler(),
    );

    final output = lines.join('\n');
    expect(output, isNot(contains('SECRET')));
    expect(output, contains('a@b.c'));
    expect(output, contains('trace-1'));
    expect(output, contains('Ann'));
  });
}
