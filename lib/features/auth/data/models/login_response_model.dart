import 'package:iqra_equestrian_schools/features/auth/data/models/auth_user_model.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/entities/login_response.dart';

class LoginResponseModel extends LoginResponse {
  const LoginResponseModel({
    required super.accessToken,
    required super.refreshToken,
    required super.user,
  });

  factory LoginResponseModel.fromJson(
    Map<String, dynamic> json, {
    String? fallbackUsername,
  }) {
    final accessToken = json['accessToken']?.toString() ?? '';
    final refreshToken = json['refreshToken']?.toString() ?? '';

    return LoginResponseModel(
      accessToken: accessToken,
      refreshToken: refreshToken,
      user: AuthUserModel.fromJwt(
        accessToken,
        fallbackUsername: fallbackUsername,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'user': (user as AuthUserModel?)?.toJson(),
    };
  }
}
