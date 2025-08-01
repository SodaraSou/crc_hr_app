import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static final SecureStorage _instance = SecureStorage._internal();
  factory SecureStorage() => _instance;
  SecureStorage._internal();

  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  static const jwtKey = 'token';

  Future<void> saveToken(String token) async {
    await secureStorage.write(key: jwtKey, value: token);
  }

  Future<String?> getToken() async {
    return await secureStorage.read(key: jwtKey);
  }

  Future<void> deleteToken() async {
    await secureStorage.delete(key: jwtKey);
  }

  Future<void> clearStorage() async {
    await secureStorage.deleteAll();
  }
}
