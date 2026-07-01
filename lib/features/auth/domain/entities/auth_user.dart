import 'package:equatable/equatable.dart';

class AuthUser extends Equatable {
  const AuthUser({
    required this.username,
    required this.role,
    required this.canEvaluate,
    this.centerId,
    this.centerName,
    this.userId,
  });

  final String username;
  final String role;
  final bool canEvaluate;
  final int? centerId;
  final String? centerName;
  final String? userId;

  bool get isBeneficiary => role.toLowerCase() == 'beneficiary';

  bool get isEmployee => role.toLowerCase() == 'employee';

  @override
  List<Object?> get props => [
    username,
    role,
    canEvaluate,
    centerId,
    centerName,
    userId,
  ];
}
