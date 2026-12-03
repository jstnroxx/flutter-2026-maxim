import 'package:flutter_test/flutter_test.dart';
import 'package:users_api/core/api/api_exception.dart';
import 'package:users_api/core/fakes/fake_user_repository.dart';
import 'package:users_api/features/users/users_model.dart';

void main() {
  group('UsersModel.load', () {
    test('fills items from the repository', () async {
      final UsersModel model = UsersModel(FakeUserRepository());

      await model.load();

      expect(model.items.length, equals(2));
      expect(model.loading, isFalse);
      expect(model.error, isNull);
    });

    test('NoConnection sets error', () async {
      final UsersModel model = UsersModel(FakeUserRepository(fail: true));

      await model.load();

      expect(model.loading, isFalse);
      expect(model.error, isA<NoConnectionException>());
    });
  });
}