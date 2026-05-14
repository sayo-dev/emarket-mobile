import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../shared/services/app_globals.dart';
import '../../shared/services/navigation_service.dart';
import '../resources/configs/env.dart';
import '../utils/logger.dart';
import 'interceptors.dart';

@lazySingleton
class ApiClient {
  final Dio _dio;
  final NavigationService _nav;
  final AppGlobals _globals;

  ApiClient(this._dio, this._nav, this._globals) {
    _dio.options.baseUrl = Env.baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 30);

    _dio.interceptors.add(
      ClientInterceptor(
        dio: _dio,
        globals: _globals,
        onUnauthorized: () => handleLogout(),
      ),
    );
  }

  void handleLogout() {
    Console.log('ApiClient', 'Logging out user...');
    _globals.reset();
    _nav.pushNamedAndRemoveUntil(AppRoute.login);
  }

  Future<Response> get(String url, {Map<String, dynamic>? params}) async {
    Console.log('ApiClient', 'GET: $url | params: $params');
    try {
      final response = await _dio.get(url, queryParameters: params);
      Console.log('ApiClient', 'SUCCESS GET: $url | Data: ${response.data}');
      return response;
    } catch (e) {
      Console.log(
        'ApiClient',
        'ERROR GET: $url | Params: $params | Type: ${e.runtimeType}',
        error: e,
      );
      rethrow;
    }
  }

  Future<Response> post(
    String url, {
    dynamic data,
    Map<String, dynamic>? params,
  }) async {
    Console.log('ApiClient', 'POST: $url | params: $params');
    try {
      final response = await _dio.post(
        url,
        data: data,
        queryParameters: params,
      );
      Console.log('ApiClient', 'SUCCESS POST: $url | Data: ${response.data}');
      return response;
    } catch (e) {
      Console.log(
        'ApiClient',
        'ERROR POST: $url | Data: $data | Type: ${e.runtimeType}',
        error: e,
      );
      rethrow;
    }
  }

  Future<Response> put(
    String url, {
    dynamic data,
    Map<String, dynamic>? params,
  }) async {
    Console.log('ApiClient', 'PUT: $url | params: $params');
    try {
      final response = await _dio.put(url, data: data, queryParameters: params);
      Console.log('ApiClient', 'SUCCESS PUT: $url | Data: ${response.data}');
      return response;
    } catch (e) {
      Console.log(
        'ApiClient',
        'ERROR PUT: $url | Data: $data | Type: ${e.runtimeType}',
        error: e,
      );
      rethrow;
    }
  }

  Future<Response> patch(
    String url, {
    dynamic data,
    Map<String, dynamic>? params,
  }) async {
    Console.log('ApiClient', 'PATCH: $url | params: $params');
    try {
      final response = await _dio.patch(
        url,
        data: data,
        queryParameters: params,
      );
      Console.log('ApiClient', 'SUCCESS PATCH: $url | Data: ${response.data}');
      return response;
    } catch (e) {
      Console.log(
        'ApiClient',
        'ERROR PATCH: $url | Data: $data | Type: ${e.runtimeType}',
        error: e,
      );
      rethrow;
    }
  }

  Future<Response> delete(
    String url, {
    dynamic data,
    Map<String, dynamic>? params,
  }) async {
    Console.log('ApiClient', 'DELETE: $url | params: $params');
    try {
      final response = await _dio.delete(
        url,
        data: data,
        queryParameters: params,
      );
      Console.log('ApiClient', 'SUCCESS DELETE: $url | Data: ${response.data}');
      return response;
    } catch (e) {
      Console.log(
        'ApiClient',
        'ERROR DELETE: $url | Data: $data | Type: ${e.runtimeType}',
        error: e,
      );
      rethrow;
    }
  }
}
