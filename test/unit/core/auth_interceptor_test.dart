import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_starter_kit/core/network/interceptors/auth_interceptor.dart';
import 'package:flutter_starter_kit/core/services/secure_storage_service.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeStorage extends Fake implements SecureStorageService {
  _FakeStorage({this.access, this.refresh});

  String? access;
  String? refresh;

  @override
  Future<String?> getAccessToken() async => access;
  @override
  Future<String?> getRefreshToken() async => refresh;
  @override
  Future<void> saveAccessToken(String token) async => access = token;
  @override
  Future<void> saveRefreshToken(String token) async => refresh = token;
}

class _FakeServer implements HttpClientAdapter {
  _FakeServer(this.respond);

  final ResponseBody Function(RequestOptions options) respond;
  final requests = <RequestOptions>[];
  final sentAuthorization = <Object?>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    sentAuthorization.add(options.headers['Authorization']);
    await Future<void>.delayed(const Duration(milliseconds: 5));
    return respond(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _json(int status, Object body) => ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );

void main() {
  const baseUrl = 'https://api.test';
  late int expiredCount;

  setUp(() => expiredCount = 0);

  Dio build(_FakeStorage storage, _FakeServer api, _FakeServer refresh) {
    final dio = Dio(BaseOptions(baseUrl: baseUrl))..httpClientAdapter = api;
    final refreshDio = Dio(BaseOptions(baseUrl: baseUrl))
      ..httpClientAdapter = refresh;
    dio.interceptors.add(
      AuthInterceptor(
        dio: dio,
        storage: storage,
        refreshDio: refreshDio,
        onSessionExpired: () => expiredCount++,
      ),
    );
    return dio;
  }

  _FakeServer apiAccepting(String token) => _FakeServer(
        (o) => o.headers['Authorization'] == 'Bearer $token'
            ? _json(200, {'ok': true})
            : _json(401, {'message': 'expired'}),
      );

  test('sends the stored access token', () async {
    final api = apiAccepting('stored');
    final dio = build(
      _FakeStorage(access: 'stored'),
      api,
      _FakeServer((_) => _json(500, {})),
    );

    await dio.get<dynamic>('/me');

    expect(api.sentAuthorization, ['Bearer stored']);
  });

  test('sends no Authorization header when signed out', () async {
    final api = _FakeServer((_) => _json(200, {}));
    final dio = build(_FakeStorage(), api, _FakeServer((_) => _json(500, {})));

    await dio.get<dynamic>('/public');

    expect(api.sentAuthorization, [null]);
  });

  test('refreshes on 401, saves the new tokens and retries', () async {
    final storage = _FakeStorage(access: 'old', refresh: 'r1');
    final refresh = _FakeServer(
      (_) => _json(200, {'access_token': 'new', 'refresh_token': 'r2'}),
    );
    final dio = build(storage, apiAccepting('new'), refresh);

    final response = await dio.get<dynamic>('/me');

    expect(response.statusCode, 200);
    expect(refresh.requests.single.data, {'refresh_token': 'r1'});
    expect(storage.access, 'new');
    expect(storage.refresh, 'r2');
  });

  test('concurrent 401s share a single refresh', () async {
    final refresh = _FakeServer((_) => _json(200, {'access_token': 'new'}));
    final dio = build(
      _FakeStorage(access: 'old', refresh: 'r1'),
      apiAccepting('new'),
      refresh,
    );

    await Future.wait([
      dio.get<dynamic>('/a'),
      dio.get<dynamic>('/b'),
      dio.get<dynamic>('/c'),
    ]);

    expect(refresh.requests, hasLength(1));
  });

  test('gives up after one retry when the server keeps answering 401',
      () async {
    final api = _FakeServer((_) => _json(401, {}));
    final dio = build(
      _FakeStorage(access: 'old', refresh: 'r1'),
      api,
      _FakeServer((_) => _json(200, {'access_token': 'new'})),
    );

    await expectLater(
      dio.get<dynamic>('/me'),
      throwsA(isA<DioException>()),
    );
    expect(api.requests, hasLength(2));
  });

  test('reports an expired session when the refresh token is rejected',
      () async {
    final dio = build(
      _FakeStorage(access: 'old', refresh: 'r1'),
      apiAccepting('new'),
      _FakeServer((_) => _json(401, {})),
    );

    await expectLater(
      dio.get<dynamic>('/me'),
      throwsA(isA<DioException>()),
    );
    expect(expiredCount, 1);
  });

  test('keeps the session when refresh fails for a temporary reason', () async {
    final dio = build(
      _FakeStorage(access: 'old', refresh: 'r1'),
      apiAccepting('new'),
      _FakeServer((_) => _json(503, {})),
    );

    await expectLater(
      dio.get<dynamic>('/me'),
      throwsA(isA<DioException>()),
    );
    expect(expiredCount, 0);
  });
}
