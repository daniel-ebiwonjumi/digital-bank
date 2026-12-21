/* import 'package:digital_bank/core/config/api_config.dart';
import 'package:digital_bank/features/auth/data/auth_service/auth_service_using_dio/auth_token_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class DioConfig {
  DioConfig(this.authTokenStorage)
    : dio = Dio(
        BaseOptions(
          baseUrl: ApiConfig.baseUrl,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
          headers: const {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      ) {
    dio.interceptors.add(
      AuthInterceptor(dio: dio, tokenStorage: authTokenStorage),
    );

    // Never log headers or bodies: they contain tokens and financial data.
    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(
          requestHeader: false,
          requestBody: true,
          responseBody: true,
        ),
      );
    }
  }

 // final AuthTokenStorage authTokenStorage;
  final Dio dio;
}

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required Dio dio,
  //  required AuthTokenStorage tokenStorage,
  }) : _dio = dio,
       _storage = tokenStorage;

  final Dio _dio;
  final AuthTokenStorage _storage;

  static const Set<String> _publicPaths = {
    ApiConfig.login,
    ApiConfig.register,
    ApiConfig.refresh,
  };

  bool _isPublic(String path) => _publicPaths.contains(path);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!_isPublic(options.path)) {
      final token = await _storage.getAccessToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    handler.next(options); // always called
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;

    final shouldRefresh =
        err.response?.statusCode == 401 &&
        !_isPublic(request.path) &&
        request.extra['retried'] != true;

    if (!shouldRefresh) return handler.next(err);

    try {
      final current = await _storage.getAccessToken();

      // If another request already refreshed, just retry with the new token.
      final alreadyRefreshed =
          current != null &&
          request.headers['Authorization'] != 'Bearer $current';

      if (!alreadyRefreshed && !await _refreshTokens()) {
        await _storage.clearTokens(); // force logout
        return handler.next(err);
      }

      final newToken = await _storage.getAccessToken();
      request.headers['Authorization'] = 'Bearer $newToken';
      request.extra['retried'] = true; // prevents infinite loops

      handler.resolve(await _dio.fetch(request));
    } on DioException catch (e) {
      handler.next(e);
    }
  }

  Future<bool> _refreshTokens() async {
    final refreshToken = await _storage.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) return false;

    try {
      // Separate Dio instance so this call skips the interceptor.
      final refreshDio = Dio(
        BaseOptions(
          baseUrl: ApiConfig.baseUrl,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
        ),
      );
      final res = await refreshDio.post(
        ApiConfig.refresh,
        data: {'refreshToken': refreshToken},
      );

      //TODO: Adjust keys to match your NestJS response.
     /* await _storage.saveTokens(
        accessToken: await _storage.getAccessToken(),
        refreshToken:
      );  */
      return true;
    } on DioException {
      return false;
    }
  }
}
*/