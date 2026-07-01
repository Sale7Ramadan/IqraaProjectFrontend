import 'package:iqra_equestrian_schools/features/auth/domain/entities/auth_user.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/entities/login_response.dart';

abstract class AuthRepository {
  Future<LoginResponse> login({
    required String username,
    required String password,
  });

  Future<String> register({required String username, required String password});

  Future<void> logout();

  Future<AuthUser?> restoreSession();

  Future<void> clearSession();
}
