import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:iqra_equestrian_schools/features/auth/domain/entities/auth_user.dart';

class TokenStorage {
  TokenStorage({FlutterSecureStorage? secureStorage})
    : _secureStorage = secureStorage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _secureStorage;

  static const _accessTokenKey = 'accessToken';
  static const _refreshTokenKey = 'refreshToken';
  static const _usernameKey = 'username';
  static const _roleKey = 'role';
  static const _canEvaluateKey = 'canEvaluate';
  static const _centerIdKey = 'centerId';
  static const _centerNameKey = 'centerName';
  static const _userIdKey = 'userId';

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _secureStorage.write(key: _accessTokenKey, value: accessToken);
    await _secureStorage.write(key: _refreshTokenKey, value: refreshToken);
  }

  Future<void> saveUser(AuthUser user) async {
    await Future.wait([
      _secureStorage.write(key: _usernameKey, value: user.username),
      _secureStorage.write(key: _roleKey, value: user.role),
      _secureStorage.write(
        key: _canEvaluateKey,
        value: user.canEvaluate.toString(),
      ),
      _secureStorage.write(key: _centerIdKey, value: user.centerId?.toString()),
      _secureStorage.write(key: _centerNameKey, value: user.centerName),
      _secureStorage.write(key: _userIdKey, value: user.userId),
    ]);
  }

  Future<String?> getAccessToken() => _secureStorage.read(key: _accessTokenKey);

  Future<String?> getRefreshToken() =>
      _secureStorage.read(key: _refreshTokenKey);

  Future<String?> getUsername() => _secureStorage.read(key: _usernameKey);

  Future<AuthUser?> getUser() async {
    final username = await _secureStorage.read(key: _usernameKey);
    final role = await _secureStorage.read(key: _roleKey);

    if (username == null || role == null) return null;

    final centerIdValue = await _secureStorage.read(key: _centerIdKey);
    return AuthUser(
      username: username,
      role: role,
      canEvaluate: (await _secureStorage.read(key: _canEvaluateKey)) == 'true',
      centerId: int.tryParse(centerIdValue ?? ''),
      centerName: await _secureStorage.read(key: _centerNameKey),
      userId: await _secureStorage.read(key: _userIdKey),
    );
  }

  Future<void> clear() => _secureStorage.deleteAll();
}
