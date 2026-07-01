import 'package:dio/dio.dart';
import 'package:iqra_equestrian_schools/core/constants/api_endpoints.dart';
import 'package:iqra_equestrian_schools/core/network/api_exception.dart';
import 'package:iqra_equestrian_schools/core/network/dio_client.dart';
import 'package:iqra_equestrian_schools/features/auth/data/models/login_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponseModel> login({
    required String username,
    required String password,
  });

  Future<String> register({required String username, required String password});

  Future<LoginResponseModel> refresh({
    required String username,
    required String refreshToken,
  });

  Future<String> logout({
    required String username,
    required String refreshToken,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._dioClient);

  final DioClient _dioClient;

  @override
  Future<LoginResponseModel> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _dioClient.dio.post<Map<String, dynamic>>(
        ApiEndpoints.login,
        data: {'username': username, 'password': password},
      );

      return LoginResponseModel.fromJson(
        response.data ?? <String, dynamic>{},
        fallbackUsername: username,
      );
    } on DioException catch (error) {
      throw _mapError(error);
    }
  }

  @override
  Future<String> register({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _dioClient.dio.post<Map<String, dynamic>>(
        ApiEndpoints.register,
        data: {'username': username, 'password': password},
      );
      return response.data?['message']?.toString() ?? 'تم التسجيل بنجاح';
    } on DioException catch (error) {
      throw _mapError(error);
    }
  }

  @override
  Future<LoginResponseModel> refresh({
    required String username,
    required String refreshToken,
  }) async {
    try {
      final response = await _dioClient.dio.post<Map<String, dynamic>>(
        ApiEndpoints.refresh,
        data: {'username': username, 'refreshToken': refreshToken},
      );

      return LoginResponseModel.fromJson(
        response.data ?? <String, dynamic>{},
        fallbackUsername: username,
      );
    } on DioException catch (error) {
      throw _mapError(error);
    }
  }

  @override
  Future<String> logout({
    required String username,
    required String refreshToken,
  }) async {
    try {
      final response = await _dioClient.dio.post<Map<String, dynamic>>(
        ApiEndpoints.logout,
        data: {'username': username, 'refreshToken': refreshToken},
      );
      return response.data?['message']?.toString() ?? 'تم تسجيل الخروج بنجاح.';
    } on DioException catch (error) {
      throw _mapError(error);
    }
  }

  ApiException _mapError(DioException error) {
    final data = error.response?.data;
    String message = 'حدث خطأ غير متوقع';

    if (data is Map<String, dynamic>) {
      message = data['message']?.toString() ?? message;
    } else if (data is String && data.isNotEmpty) {
      message = data;
    } else if (error.message != null) {
      message = error.message!;
    }

    return ApiException(message, statusCode: error.response?.statusCode);
  }
}
