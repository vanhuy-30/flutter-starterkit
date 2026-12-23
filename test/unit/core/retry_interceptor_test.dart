import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_starter_kit/core/network/interceptors/retry_interceptor.dart';
import 'package:flutter_starter_kit/core/services/retry_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('retries relative paths until the server recovers', () async {
    var calls = 0;
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    server.listen((request) async {
      request.response.statusCode = ++calls <= 2 ? 503 : 200;
      await request.response.close();
    });

    final dio = Dio(BaseOptions(baseUrl: 'http://127.0.0.1:${server.port}'));
    dio.interceptors.add(
      RetryInterceptor(
        dio: dio,
        defaultPolicy: const RetryPolicy(retryDelay: Duration.zero),
      ),
    );

    final response = await dio.get<dynamic>('/ping');

    expect(response.statusCode, 200);
    expect(calls, 3);
  });
}
