import 'package:iqra_equestrian_schools/core/storage/token_storage.dart';
import 'package:iqra_equestrian_schools/core/utils/jwt_helper.dart';
import 'package:iqra_equestrian_schools/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/entities/auth_user.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/entities/login_response.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required TokenStorage tokenStorage,
  }) : _remoteDataSource = remoteDataSource,
       _tokenStorage = tokenStorage;

  final AuthRemoteDataSource _remoteDataSource;
  final TokenStorage _tokenStorage;

  @override
  Future<LoginResponse> login({
    required String username,
    required String password,
  }) async {
    final response = await _remoteDataSource.login(
      username: username,
      password: password,
    );
    await _tokenStorage.saveTokens(
      accessToken: response.accessToken,
      refreshToken: response.refreshToken,
    );
    await _tokenStorage.saveUser(response.user);
    return response;
  }

  @override
  Future<String> register({
    required String username,
    required String password,
  }) {
    return _remoteDataSource.register(username: username, password: password);
  }

  @override
  Future<void> logout() async {
    final username = await _tokenStorage.getUsername();
    final refreshToken = await _tokenStorage.getRefreshToken();

    try {
      if (username != null && refreshToken != null) {
        await _remoteDataSource.logout(
          username: username,
          refreshToken: refreshToken,
        );
      }
    } finally {
      await _tokenStorage.clear();
    }
  }

  @override
  Future<AuthUser?> restoreSession() async {
    final accessToken = await _tokenStorage.getAccessToken();
    if (accessToken == null) return null;

    if (JwtHelper.isExpired(accessToken)) {
      final username = await _tokenStorage.getUsername();
      final refreshToken = await _tokenStorage.getRefreshToken();

      if (username == null || refreshToken == null) {
        await _tokenStorage.clear();
        return null;
      }

      final refreshed = await _remoteDataSource.refresh(
        username: username,
        refreshToken: refreshToken,
      );
      await _tokenStorage.saveTokens(
        accessToken: refreshed.accessToken,
        refreshToken: refreshed.refreshToken,
      );
      await _tokenStorage.saveUser(refreshed.user);
      return refreshed.user;
    }

    return _tokenStorage.getUser();
  }

  @override
  Future<void> clearSession() => _tokenStorage.clear();
}
