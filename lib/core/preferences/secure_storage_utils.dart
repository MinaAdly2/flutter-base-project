import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Encrypted storage for sensitive values (tokens ...)
/// Keychain on iOS, encrypted shared preferences on Android
class SecureStorageUtils {
  const SecureStorageUtils._();

  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  static Future<void> clearData() => _storage.deleteAll();

  static Future<void> remove(String key) => _storage.delete(key: key);

  static Future<void> setString(String key, String value) =>
      _storage.write(key: key, value: value);

  static Future<String?> getString(String key) => _storage.read(key: key);
}
