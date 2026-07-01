import 'package:dio/dio.dart';
import 'package:iqra_equestrian_schools/core/constants/api_endpoints.dart';
import 'package:iqra_equestrian_schools/core/network/auth_interceptor.dart';

class DioClient {
  DioClient({required AuthInterceptor authInterceptor}) {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: {'Content-Type': 'application/json'},
      ),
    );
    dio.interceptors.add(authInterceptor);
  }

  late final Dio dio;
}
