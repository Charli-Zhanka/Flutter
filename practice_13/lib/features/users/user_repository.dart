import '../../core/api/api_client.dart';
import '../../core/api/api_exception.dart';
import 'user.dart';
import 'users_cache.dart';

typedef UsersResult = ({List<User> items, bool fromCache});

abstract interface class UserRepository {
  Future<UsersResult> getAll();
  Future<User> getById(int id);
  Future<User> create(User draft);
}

class HttpUserRepository implements UserRepository {
  HttpUserRepository(this._api, this._cache);

  final ApiClient _api;
  final UsersCache _cache;

  Future<List<User>> _fetch() async {
    try {
      final data = await _api.getJson('/users') as List<dynamic>;
      return [for (final m in data) User.fromJson(m as Map<String, dynamic>)];
    } on TypeError {
      throw const BadResponseException('users: lat is not a String');
    }
  }

  @override
  Future<UsersResult> getAll() async {
    try {
      final fresh = await _fetch();
      await _cache.save(fresh);
      return (items: fresh, fromCache: false);
    } on NoConnectionException {
      final saved = await _cache.load();
      if (saved == null) rethrow;
      return (items: saved, fromCache: true);
    }
  }

  @override
  Future<User> getById(int id) async {
    try {
      final data = await _api.getJson('/users/$id');
      return User.fromJson(data as Map<String, dynamic>);
    } on TypeError {
      throw const BadResponseException('users: lat is not a String');
    }
  }

  @override
  Future<User> create(User draft) async {
    try {
      final data = await _api.postJson('/users', draft.toJson());
      return User.fromJson(data as Map<String, dynamic>);
    } on TypeError {
      throw const BadResponseException('users: lat is not a String');
    }
  }
}