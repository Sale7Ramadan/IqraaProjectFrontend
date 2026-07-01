import 'package:jwt_decoder/jwt_decoder.dart';

class JwtHelper {
  const JwtHelper._();

  static Map<String, dynamic> decode(String token) {
    return JwtDecoder.decode(token);
  }

  static bool isExpired(String token) {
    return JwtDecoder.isExpired(token);
  }

  static String? readString(Map<String, dynamic> claims, List<String> keys) {
    for (final key in keys) {
      final value = claims[key];
      if (value != null) return value.toString();
    }
    return null;
  }

  static bool readBool(Map<String, dynamic> claims, List<String> keys) {
    final value = readString(claims, keys);
    return value == 'true' || value == 'True' || value == '1';
  }

  static int? readInt(Map<String, dynamic> claims, List<String> keys) {
    return int.tryParse(readString(claims, keys) ?? '');
  }
}
