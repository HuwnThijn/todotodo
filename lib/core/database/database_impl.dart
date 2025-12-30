
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:oziquitsmoking/core/database/database.dart';

class DatabaseImpl implements Database {
  late final FlutterSecureStorage _storage;

  DatabaseImpl() {
    init();
  }

  @override
  Future<void> init() async {
    _storage = const FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
      iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
    );
  }

  @override
  Future<void> clear() {
    return _storage.deleteAll();
  }

  @override
  Future<bool> containsKey(String key) {
    return _storage.containsKey(key: key);
  }

  @override
  Future<void> deleteKey(String key) {
    return _storage.delete(key: key);
  }

  @override
  Future<Map<String, String>> getAllKeys() {
    return _storage.readAll();
  }

  @override
  Future<String> getKey(String key) {
    return _storage.read(key: key).then((value) => value ?? '');
  }

  @override
  Future<void> setKey(String key, String value) {
    return _storage.write(key: key, value: value);
  }
}
