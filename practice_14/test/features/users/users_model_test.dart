import 'package:flutter_test/flutter_test.dart';
import 'package:practice_14/core/api/api_exception.dart';
import 'package:practice_14/features/users/fake_user_repository.dart';
import 'package:practice_14/features/users/users_model.dart';

void main() {
  group('UsersModel', () {
    test('loads items from FakeUserRepository', () async {
      final model = UsersModel(FakeUserRepository());

      await model.load();

      expect(model.items.length, 2);
      expect(model.loading, isFalse);
      expect(model.error, isNull);
    });

    test('sets NoConnectionException on failure', () async {
      final model = UsersModel(FakeUserRepository(fail: true));

      await model.load();

      expect(model.error, isA<NoConnectionException>());
      expect(model.loading, isFalse);
    });
  });
}
