import 'package:users_api/core/storage/secure_store.dart';

class InMemorySecureStore implements SecureStore {
  String? _token;

  @override
  Future<void> saveToken(String token) async {
    _token = token;
  }

  @override
  Future<String?> readToken() async {
    return _token;
  }

  @override
  Future<void> clear() async {
    _token = null;
  }
}