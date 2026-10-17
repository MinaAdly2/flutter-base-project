import 'package:shared_preferences/shared_preferences.dart';

class PreferencesUtils {
  static Future<SharedPreferences>? _instanceFuture;

  static Future<SharedPreferences> getSharedPreference() {
    return _instanceFuture ??= SharedPreferences.getInstance();
  }

  static Future<bool> clearData() async {
    return (await getSharedPreference()).clear();
  }

  static Future<bool> remove(String key) async {
    return (await getSharedPreference()).remove(key);
  }

  static Future<bool> setString(String key, String value) async {
    return (await getSharedPreference()).setString(key, value);
  }

  static Future<String?> getString(String key) async {
    return (await getSharedPreference()).getString(key);
  }

  static Future<bool> setInt(String key, int value) async {
    return (await getSharedPreference()).setInt(key, value);
  }

  static Future<int?> getInt(String key) async {
    return (await getSharedPreference()).getInt(key);
  }

  static Future<bool> setBool(String key, bool value) async {
    return (await getSharedPreference()).setBool(key, value);
  }

  static Future<bool> getBool(String key) async {
    final result = (await getSharedPreference()).getBool(key);
    if (result != null) {
      return result;
    }
    return false;
  }
}
