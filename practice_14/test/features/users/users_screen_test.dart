import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practice_14/core/api/api_exception.dart';
import 'package:practice_14/features/settings/settings_model.dart';
import 'package:practice_14/features/users/user.dart';
import 'package:practice_14/features/users/user_repository.dart';
import 'package:practice_14/features/users/users_model.dart';
import 'package:practice_14/features/users/users_screen.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'package:practice_14/core/api/api_client.dart';
import 'package:practice_14/core/storage/secure_store.dart';

class _FakeStore implements SecureStore {
  @override
  Future<void> clear() async {}

  @override
  Future<String?> readToken() async => null;

  @override
  Future<void> saveToken(String token) async {}
}

class _FakeSettingsModel extends ChangeNotifier implements SettingsModel {
  @override
  bool get dark => false;

  @override
  String? get city => null;

  @override
  String? get avatarPath => null;

  @override
  String host = 'jsonplaceholder.typicode.com';

  @override
  late final ApiClient api = ApiClient(http.Client(), _FakeStore());

  @override
  Future<void> setDark(bool v) async {}

  @override
  Future<void> setCity(String? c) async {}

  @override
  Future<void> setAvatar(String? p) async {}

  @override
  Future<void> setHost(String value) async {
    host = value;
  }
}

class _RetryHangsRepo implements UserRepository {
  int _calls = 0;

  @override
  Future<UsersResult> getAll() {
    _calls++;
    if (_calls == 1) {
      return Future.error(const NoConnectionException());
    }
    return Completer<UsersResult>().future;
  }

  @override
  Future<User> getById(int id) => throw UnimplementedError();

  @override
  Future<User> create(User draft) => throw UnimplementedError();
}

void main() {
  testWidgets('shows the offline view and Retry', (tester) async {
    final settings = _FakeSettingsModel();
    final model = UsersModel(_RetryHangsRepo());
    await model.load();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SettingsModel>.value(value: settings),
          ChangeNotifierProvider<UsersModel>.value(value: model),
        ],
        child: const MaterialApp(home: UsersScreen()),
      ),
    );

    expect(find.text('No connection'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
