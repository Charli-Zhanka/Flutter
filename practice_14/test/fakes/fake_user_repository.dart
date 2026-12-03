import 'package:practice_14/core/api/api_exception.dart';
import 'package:practice_14/features/users/user.dart';
import 'package:practice_14/features/users/user_repository.dart';

class FakeUserRepository implements UserRepository {
  FakeUserRepository({this.fail = false});

  final bool fail;

  final List<User> _users = [
    User.draft(
      name: 'Aiganym Bakyt',
      username: 'aiganym',
      email: 'aiganym@example.com',
    ),
    User.draft(
      name: 'Test User',
      username: 'testuser',
      email: 'test@example.com',
    ),
  ];

  @override
  Future<UsersResult> getAll() async {
    if (fail) {
      throw const NoConnectionException();
    }

    return (items: List.of(_users), fromCache: false);
  }

  @override
  Future<User> getById(int id) async {
    return _users.firstWhere((user) => user.id == id);
  }

  @override
  Future<User> create(User draft) async {
    final user = User(
      id: _users.length + 1,
      name: draft.name,
      username: draft.username,
      email: draft.email,
      phone: draft.phone,
      website: draft.website,
      address: draft.address,
      company: draft.company,
    );

    _users.add(user);
    return user;
  }
}
