import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:practice_13/core/api/api_client.dart';
import 'package:practice_13/core/api/api_exception.dart';
import 'package:practice_13/core/storage/secure_store.dart';
import 'package:practice_13/features/users/user.dart';
import 'package:practice_13/features/users/user_repository.dart';
import 'package:practice_13/features/users/users_cache.dart';

class _FakeStore implements SecureStore {
  String? _token;

  @override
  Future<void> clear() async => _token = null;

  @override
  Future<String?> readToken() async => _token;

  @override
  Future<void> saveToken(String token) async => _token = token;
}

class _EmptyCache implements UsersCache {
  @override
  Future<List<User>?> load() async => null;

  @override
  Future<void> save(List<User> list) async {}
}

void main() {
  test('404 throws NotFoundException', () async {
    final client =
    MockClient((_) async => http.Response('{"error":"gone"}', 404));
    final repo = HttpUserRepository(
      ApiClient(_FakeStore(), client: client),
      _EmptyCache(),
    );

    await expectLater(
          () => repo.getById(99),
      throwsA(isA<NotFoundException>()),
    );
  });

  test('500 throws ServerException', () async {
    final client = MockClient((_) async => http.Response('error', 500));
    final repo = HttpUserRepository(
      ApiClient(_FakeStore(), client: client),
      _EmptyCache(),
    );

    await expectLater(
          () => repo.getById(1),
      throwsA(isA<ServerException>()),
    );
  });

  test('SocketException throws NoConnectionException', () async {
    final client =
    MockClient((_) async => throw const SocketException('down'));
    final repo = HttpUserRepository(
      ApiClient(_FakeStore(), client: client),
      _EmptyCache(),
    );

    await expectLater(
          () => repo.getAll(),
      throwsA(isA<NoConnectionException>()),
    );
  });
  test('invalid lat type throws BadResponseException', () async {
    final client = MockClient(
          (_) async => http.Response(
        '[{"id":1,"name":"Leanne","username":"Bret","email":"a@b.c","phone":"123","website":"x.org","address":{"city":"City","geo":{"lat":-37.3159,"lng":"81.1496"}}}]',
        200,
      ),
    );
    final repo = HttpUserRepository(
      ApiClient(_FakeStore(), client: client),
      _EmptyCache(),
    );

    await expectLater(
          () => repo.getAll(),
      throwsA(isA<BadResponseException>()),
    );
  });
}