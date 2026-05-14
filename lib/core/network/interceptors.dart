import 'dart:ui';
import 'package:dio/dio.dart';
import '../../core/resources/configs/api_endpoints.dart';
import '../../shared/services/app_globals.dart';
import '../utils/logger.dart';

class ClientInterceptor extends Interceptor {
  final Dio dio;
  final AppGlobals globals;
  final VoidCallback onUnauthorized;
  bool _isLoggingOut = false;

  final Dio _refreshDio = Dio();
  Future<void>? _refreshFuture;

  ClientInterceptor({
    required this.dio,
    required this.globals,
    required this.onUnauthorized,
  }) {
    _refreshDio.options.baseUrl = dio.options.baseUrl;
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = globals.accessToken.value;
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    options.headers['Accept'] = 'application/json';

    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401 && !_isLoggingOut) {
      final path = err.requestOptions.path;

      // Avoid infinite loop if refresh token endpoint fails with 401
      if (path.contains(ApiEndpoints.refreshToken)) {
        Console.log('Auth', '401 on refresh token detected. Logging out...');
        _isLoggingOut = true;
        onUnauthorized();
        _isLoggingOut = false;
        return super.onError(err, handler);
      }

      Console.log('Auth', '401 Unauthorized caught. Attempting token refresh...');
      final refreshToken = globals.refreshToken.value;

      if (refreshToken == null) {
        _isLoggingOut = true;
        onUnauthorized();
        _isLoggingOut = false;
        return super.onError(err, handler);
      }

      try {
        _refreshFuture ??= _refreshToken(refreshToken);
        await _refreshFuture;
        _refreshFuture = null;

        final options = err.requestOptions;
        final newToken = globals.accessToken.value;
        options.headers['Authorization'] = 'Bearer $newToken';

        final response = await dio.fetch(options);
        return handler.resolve(response);
      } catch (e) {
        _refreshFuture = null;
        _isLoggingOut = true;
        onUnauthorized();
        _isLoggingOut = false;
        return super.onError(err, handler);
      }
    }
    super.onError(err, handler);
  }

  Future<void> _refreshToken(String token) async {
    try {
      Console.log('Auth', 'Refreshing token...');
      final response = await _refreshDio.post(
        ApiEndpoints.refreshToken,
        data: {'refresh_token': token}, // Adjust to match backend expected field if different
      );

      final data = response.data['data'];
      final newAccessToken = data['accessToken'];
      final newRefreshToken = data['refreshToken'];

      await globals.setToken(
        accessToken: newAccessToken,
        refreshToken: newRefreshToken,
      );
      Console.log('Auth', 'Token refresh successful.');
    } catch (e) {
      Console.log('Auth', 'Token refresh failed.', error: e);
      rethrow;
    }
  }
}
