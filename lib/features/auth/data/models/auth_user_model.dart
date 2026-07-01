import 'package:iqra_equestrian_schools/core/utils/jwt_helper.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/entities/auth_user.dart';

class AuthUserModel extends AuthUser {
  const AuthUserModel({
    required super.username,
    required super.role,
    required super.canEvaluate,
    super.centerId,
    super.centerName,
    super.userId,
  });

  factory AuthUserModel.fromJwt(String token, {String? fallbackUsername}) {
    final claims = JwtHelper.decode(token);
    final username =
        JwtHelper.readString(claims, const [
          'username',
          'unique_name',
          'name',
          'sub',
          'http://schemas.xmlsoap.org/ws/2005/05/identity/claims/name',
        ]) ??
        fallbackUsername ??
        '';

    final role =
        JwtHelper.readString(claims, const [
          'role',
          'Role',
          'http://schemas.microsoft.com/ws/2008/06/identity/claims/role',
        ]) ??
        'Beneficiary';

    return AuthUserModel(
      username: username,
      role: role,
      canEvaluate: JwtHelper.readBool(claims, const [
        'CanEvaluate',
        'canEvaluate',
      ]),
      centerId: JwtHelper.readInt(claims, const ['CenterId', 'centerId']),
      centerName: JwtHelper.readString(claims, const [
        'CenterName',
        'centerName',
      ]),
      userId: JwtHelper.readString(claims, const [
        'userId',
        'UserId',
        'nameid',
        'http://schemas.xmlsoap.org/ws/2005/05/identity/claims/nameidentifier',
      ]),
    );
  }

  factory AuthUserModel.fromJson(Map<String, dynamic> json) {
    return AuthUserModel(
      username: json['username']?.toString() ?? '',
      role: json['role']?.toString() ?? 'Beneficiary',
      canEvaluate:
          json['canEvaluate'] == true ||
          json['CanEvaluate'] == true ||
          json['canEvaluate']?.toString() == 'true',
      centerId: int.tryParse(json['centerId']?.toString() ?? ''),
      centerName: json['centerName']?.toString(),
      userId: json['userId']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'role': role,
      'canEvaluate': canEvaluate,
      'centerId': centerId,
      'centerName': centerName,
      'userId': userId,
    };
  }
}
