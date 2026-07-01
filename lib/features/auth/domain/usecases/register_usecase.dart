import 'package:iqra_equestrian_schools/features/auth/domain/repositories/auth_repository.dart';

class RegisterUseCase {
  const RegisterUseCase(this._repository);

  final AuthRepository _repository;

  Future<String> call({required String username, required String password}) {
    return _repository.register(username: username, password: password);
  }
}
