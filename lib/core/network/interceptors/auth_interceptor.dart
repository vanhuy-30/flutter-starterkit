import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_starter_kit/core/services/secure_storage_service.dart';

/// Adds the stored access token to requests and refreshes it once on a 401.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required Dio dio,
    required SecureStorageService storage,
    required VoidCallback onSessionExpired,
    Dio? refreshDio,
    this.refreshPath = '/refresh',
  })  : _dio = dio,
        _storage = storage,
        _onSessionExpired = onSessionExpired,
        // A separate client, so that a refresh never triggers another refresh.
        _refreshDio = refreshDio ?? Dio(dio.options.copyWith());

  static const _authorization = 'Authorization';
  static const _retried = 'auth_retried';

  /// Endpoint that exchanges `refresh_token` for a new `access_token`.
  final String refreshPath;

  final Dio _dio;
  final Dio _refreshDio;
  final SecureStorageService _storage;
  final VoidCallback _onSessionExpired;

  Future<bool>? _ongoingRefresh;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await _storage.getAccessToken();
      if (token != null) options.headers[_authorization] = 'Bearer $token';
      handler.next(options);
    } catch (error, stackTrace) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;
    final sentToken = request.headers[_authorization];
    final canRecover = err.response?.statusCode == 401 &&
        sentToken != null &&
        request.extra[_retried] != true;

    try {
      if (!canRecover || !await _ensureFreshToken(sentToken)) {
        return handler.next(err);
      }

      request.extra[_retried] = true;
      final data = request.data;
      // A FormData stream can only be sent once.
      if (data is FormData) request.data = data.clone();
      handler.resolve(await _dio.fetch<dynamic>(request));
    } on DioException catch (retryError) {
      handler.next(retryError);
    } catch (_) {
      handler.next(err);
    }
  }

  /// Returns whether a token newer than [rejectedToken] is available.
  Future<bool> _ensureFreshToken(Object rejectedToken) async {
    final current = await _storage.getAccessToken();
    if (current != null && 'Bearer $current' != rejectedToken) return true;

    return _ongoingRefresh ??=
        _refresh().whenComplete(() => _ongoingRefresh = null);
  }

  Future<bool> _refresh() async {
    final refreshToken = await _storage.getRefreshToken();
    if (refreshToken == null) {
      _onSessionExpired();
      return false;
    }

    try {
      final response = await _refreshDio.post<Map<String, dynamic>>(
        refreshPath,
        data: {'refresh_token': refreshToken},
      );
      final accessToken = response.data?['access_token'];
      if (accessToken is! String) return false;

      await _storage.saveAccessToken(accessToken);
      final newRefreshToken = response.data?['refresh_token'];
      if (newRefreshToken is String) {
        await _storage.saveRefreshToken(newRefreshToken);
      }
      return true;
    } on DioException catch (error) {
      // Only a rejected refresh token ends the session. Being offline or a
      // server outage must not sign the user out.
      if (const [400, 401, 403].contains(error.response?.statusCode)) {
        _onSessionExpired();
      }
      return false;
    }
  }
}
