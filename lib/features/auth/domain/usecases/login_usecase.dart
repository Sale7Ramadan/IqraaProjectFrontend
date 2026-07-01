import 'package:iqra_equestrian_schools/features/auth/domain/entities/login_response.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  Future<LoginResponse> call({
    required String username,
    required String password,
  }) {
    return _repository.login(username: username, password: password);
  }
}
