import 'package:dio/dio.dart';
import 'package:iqra_equestrian_schools/core/constants/api_endpoints.dart';
import 'package:iqra_equestrian_schools/core/storage/token_storage.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required TokenStorage tokenStorage,
    required Dio refreshDio,
    required Future<void> Function() onSessionExpired,
  }) : _tokenStorage = tokenStorage,
       _refreshDio = refreshDio,
       _onSessionExpired = onSessionExpired {
    _refreshDio.options = BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
    );
  }

  final TokenStorage _tokenStorage;
  final Dio _refreshDio;
  final Future<void> Function() _onSessionExpired;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final skipAuth =
        options.path == ApiEndpoints.login ||
        options.path == ApiEndpoints.register ||
        options.path == ApiEndpoints.refresh;

    if (!skipAuth) {
      final token = await _tokenStorage.getAccessToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final requestOptions = err.requestOptions;
    final alreadyRetried = requestOptions.extra['tokenRefreshRetried'] == true;

    if (err.response?.statusCode == 401 && !alreadyRetried) {
      final refreshed = await _refreshToken();
      if (refreshed != null) {
        requestOptions.extra['tokenRefreshRetried'] = true;
        requestOptions.headers['Authorization'] = 'Bearer $refreshed';

        try {
          final response = await _refreshDio.fetch<dynamic>(requestOptions);
          handler.resolve(response);
          return;
        } on DioException catch (retryError) {
          handler.reject(retryError);
          return;
        }
      }

      await _tokenStorage.clear();
      await _onSessionExpired();
    }

    handler.next(err);
  }

  Future<String?> _refreshToken() async {
    final username = await _tokenStorage.getUsername();
    final refreshToken = await _tokenStorage.getRefreshToken();

    if (username == null || refreshToken == null) {
      return null;
    }

    try {
      final response = await _refreshDio.post<Map<String, dynamic>>(
        ApiEndpoints.refresh,
        data: {'username': username, 'refreshToken': refreshToken},
      );

      final data = response.data;
      final accessToken = data?['accessToken'] as String?;
      final newRefreshToken = data?['refreshToken'] as String?;

      if (accessToken == null || newRefreshToken == null) {
        return null;
      }

      await _tokenStorage.saveTokens(
        accessToken: accessToken,
        refreshToken: newRefreshToken,
      );
      return accessToken;
    } on DioException {
      return null;
    }
  }
}
