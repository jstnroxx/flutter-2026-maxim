import 'package:users_api/features/users/users_cache.dart';
import 'package:users_api/features/users/user.dart';

class InMemoryUsersCache implements UsersCache {
  List<User>? _stored;

  @override
  Future<void> save(List<User> users) async {
    _stored = List<User>.of(users);
  }

  @override
  Future<List<User>?> load() async {
    return _stored;
  }
}