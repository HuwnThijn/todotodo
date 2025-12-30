abstract class Database {
  Future<void> init();
  Future<String> getKey(String key);
  Future<void> setKey(String key, String value);
  Future<void> deleteKey(String key);
  Future<void> clear();
  Future<bool> containsKey(String key);
  Future<Map<String, String>> getAllKeys();
}
