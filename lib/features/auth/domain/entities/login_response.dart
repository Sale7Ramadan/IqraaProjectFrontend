import 'package:equatable/equatable.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/entities/auth_user.dart';

class LoginResponse extends Equatable {
  const LoginResponse({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });

  final String accessToken;
  final String refreshToken;
  final AuthUser user;

  @override
  List<Object?> get props => [accessToken, refreshToken, user];
}
