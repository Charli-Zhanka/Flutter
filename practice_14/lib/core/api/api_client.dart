import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../storage/secure_store.dart';
import 'api_exception.dart';

class ApiClient {
  ApiClient(
      this._store, {
        http.Client? client,
        this.host = 'jsonplaceholder.typicode.com',
      }) : _client = client ?? http.Client();

  final http.Client _client;
  final SecureStore _store;
  final String host;

  Uri _uri(String path) {
    final local = host.startsWith('10.') ||
        host.startsWith('192.168.') ||
        host.startsWith('localhost');
    return Uri.parse('${local ? 'http' : 'https'}://$host$path');
  }

  Future<Map<String, String>> _headers() async => {
    'Accept': 'application/json',
    if (await _store.readToken() case final t?) 'Authorization': 'Bearer $t',
  };

  Future<dynamic> getJson(String path) async {
    final res = await _send((h) => _client.get(_uri(path), headers: h));
    return _decode(_check(res));
  }

  Future<dynamic> postJson(String path, Map<String, dynamic> body) async {
    final res = await _send((h) => _client.post(
      _uri(path),
      headers: {...h, 'Content-Type': 'application/json'},
      body: jsonEncode(body),
    ));
    return _decode(_check(res));
  }

  Future<http.Response> _send(
      Future<http.Response> Function(Map<String, String> headers) call,
      ) async {
    try {
      return await call(await _headers()).timeout(const Duration(seconds: 10));
    } on SocketException {
      throw const NoConnectionException();
    } on http.ClientException {
      throw const NoConnectionException();
    } on TimeoutException {
      throw const NoConnectionException();
    }
  }

  http.Response _check(http.Response res) {
    final code = res.statusCode;
    if (code >= 200 && code < 300) return res;
    if (code == 404) throw const NotFoundException();
    if (code >= 500) throw ServerException(code);
    throw BadResponseException('HTTP $code');
  }

  dynamic _decode(http.Response res) {
    try {
      return jsonDecode(res.body);
    } on FormatException {
      throw const BadResponseException('invalid JSON');
    }
  }
}