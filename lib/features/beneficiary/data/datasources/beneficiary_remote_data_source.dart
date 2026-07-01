import 'package:dio/dio.dart';
import 'package:iqra_equestrian_schools/core/constants/api_endpoints.dart';
import 'package:iqra_equestrian_schools/core/network/api_exception.dart';
import 'package:iqra_equestrian_schools/core/network/dio_client.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/data/models/center_model.dart';
import 'package:iqra_equestrian_schools/features/beneficiary/data/models/horse_model.dart';

abstract class BeneficiaryRemoteDataSource {
  Future<List<CenterModel>> getCenters();

  Future<List<HorseModel>> getHorsesByCenter(int centerId);

  Future<String> requestToJoin(int centerId);
}

class BeneficiaryRemoteDataSourceImpl implements BeneficiaryRemoteDataSource {
  BeneficiaryRemoteDataSourceImpl(this._dioClient);

  final DioClient _dioClient;

  @override
  Future<List<CenterModel>> getCenters() async {
    try {
      final response = await _dioClient.dio.get<List<dynamic>>(
        ApiEndpoints.centers,
      );
      return (response.data ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(CenterModel.fromJson)
          .toList();
    } on DioException catch (error) {
      throw _mapError(error);
    }
  }

  @override
  Future<List<HorseModel>> getHorsesByCenter(int centerId) async {
    try {
      final response = await _dioClient.dio.get<List<dynamic>>(
        ApiEndpoints.horsesByCenter,
        queryParameters: {'centerId': centerId},
      );
      return (response.data ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(HorseModel.fromJson)
          .toList();
    } on DioException catch (error) {
      throw _mapError(error);
    }
  }

  @override
  Future<String> requestToJoin(int centerId) async {
    try {
      final response = await _dioClient.dio.post<Map<String, dynamic>>(
        ApiEndpoints.requestToJoin,
        data: {'centerId': centerId},
      );
      return response.data?['message']?.toString() ??
          'تم إرسال طلب الانضمام بنجاح.';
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
