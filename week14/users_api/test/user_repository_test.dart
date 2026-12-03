import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';
import 'package:http/http.dart' as http;
import 'package:users_api/core/fakes/in_memory_secure_store.dart';
import 'package:users_api/core/fakes/in_memory_users_cache.dart';
import 'package:users_api/features/users/user_repository.dart';
import 'package:users_api/core/api/api_exception.dart';
import 'package:users_api/core/api/api_client.dart';

HttpUserRepository repoWith(MockClient client) {
  return HttpUserRepository(ApiClient(client, InMemorySecureStore()), InMemoryUsersCache());
}

void main() {
  group('HttpUserRepository error mapping', () {
    test('404 -> NotFoundException', () {
      final MockClient client = MockClient((http.Request request) async {
        return http.Response('{"error": "gone"}', 404);
      });

      expect(repoWith(client).getById(99), throwsA(isA<NotFoundException>()));
    });

    test('500 -> ServerException', () {
      final MockClient client = MockClient((http.Request request) async {
        throw const ServerException(500);
      });

      expect(repoWith(client).getById(99), throwsA(isA<ServerException>()));
    });

    test('SocketException -> NoConnectionException', () {
      final MockClient client = MockClient((http.Request request) async {
        throw const SocketException('down');
      });

      expect(repoWith(client).getById(99), throwsA(isA<NoConnectionException>()));
    });
  });
}