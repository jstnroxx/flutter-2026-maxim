import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract interface class SecureStore {
  Future<void> saveToken(String token);
  Future<String?> readToken();
  Future<void> clear();
}

class DiskSecureStore implements SecureStore {
  const DiskSecureStore();

  static const String _key = 'authToken';
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  @override
  Future<void> saveToken(String token) async {
    await _storage.write(key: _key, value: token);
  }

  @override
  Future<String?> readToken() async {
    return _storage.read(key: _key);
  }

  @override
  Future<void> clear() async {
    await _storage.delete(key: _key);
  }
}