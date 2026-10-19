import 'package:flutter_base_project/core/preferences/preferences_keys.dart';
import 'package:flutter_base_project/core/preferences/preferences_utils.dart';
import 'package:flutter_base_project/core/preferences/secure_storage_utils.dart';

class PreferencesManager {
  Future<bool> clearData() async {
    final String? locale = await getLocale();
    final String? themeMode = await getThemeMode();
    await PreferencesUtils.clearData();
    await SecureStorageUtils.clearData();
    if (locale != null) await setLocale(locale);
    if (themeMode != null) await setThemeMode(themeMode);
    await setShowOnboarding();

    return true;
  }

  Future<bool> setLocale(String data) async {
    return await PreferencesUtils.setString(PreferencesKeys.lang.name, data);
  }

  Future<String?> getLocale() async {
    return await PreferencesUtils.getString(PreferencesKeys.lang.name);
  }

  Future<bool> setThemeMode(String data) async {
    return await PreferencesUtils.setString(PreferencesKeys.themeMode.name, data);
  }

  Future<String?> getThemeMode() async {
    return await PreferencesUtils.getString(PreferencesKeys.themeMode.name);
  }

  Future<void> setLoggedIn() async {
    await PreferencesUtils.setBool(PreferencesKeys.isLoggedIn.name, true);
  }

  Future<bool> isLoggedIn() async {
    return await PreferencesUtils.getBool(PreferencesKeys.isLoggedIn.name);
  }

  // Tokens are kept in secure storage, not in plain shared preferences
  Future<void> setAccessToken(String data) async {
    await SecureStorageUtils.setString(PreferencesKeys.accessToken.name, data);
  }

  Future<String?> getAccessToken() async {
    return await SecureStorageUtils.getString(PreferencesKeys.accessToken.name);
  }

  Future<void> setRefreshToken(String data) async {
    await SecureStorageUtils.setString(PreferencesKeys.refreshToken.name, data);
  }

  Future<String?> getRefreshToken() async {
    return await SecureStorageUtils.getString(
      PreferencesKeys.refreshToken.name,
    );
  }

  /// [expiresAt] is an absolute time, not the raw `expires_in` seconds
  Future<void> setTokenExpiresAt(DateTime expiresAt) async {
    await PreferencesUtils.setInt(
      PreferencesKeys.tokenExpiresAt.name,
      expiresAt.millisecondsSinceEpoch,
    );
  }

  Future<DateTime?> getTokenExpiresAt() async {
    final int? millis = await PreferencesUtils.getInt(
      PreferencesKeys.tokenExpiresAt.name,
    );
    return millis == null ? null : DateTime.fromMillisecondsSinceEpoch(millis);
  }

  /// [expiresIn] is the token lifetime in seconds as returned by the api
  Future<void> setTokenData(
    String accessToken,
    String? refreshToken,
    int expiresIn,
  ) async {
    await setAccessToken(accessToken);
    await setTokenExpiresAt(DateTime.now().add(Duration(seconds: expiresIn)));
    if (refreshToken != null) {
      await setRefreshToken(refreshToken);
    }
  }

  Future<void> setName(String data) async {
    await PreferencesUtils.setString(PreferencesKeys.name.name, data);
  }

  Future<String?> getName() async {
    return await PreferencesUtils.getString(PreferencesKeys.name.name);
  }

  Future<void> setUserImageUrl(String data) async {
    await PreferencesUtils.setString(PreferencesKeys.userImageUrl.name, data);
  }

  Future<String?> getUserImageUrl() async {
    return await PreferencesUtils.getString(PreferencesKeys.userImageUrl.name);
  }

  Future<void> setEmail(String data) async {
    await PreferencesUtils.setString(PreferencesKeys.email.name, data);
  }

  Future<String?> getEmail() async {
    return await PreferencesUtils.getString(PreferencesKeys.email.name);
  }

  Future<void> setId(String data) async {
    await PreferencesUtils.setString(PreferencesKeys.id.name, data);
  }

  Future<String?> getId() async {
    return await PreferencesUtils.getString(PreferencesKeys.id.name);
  }

  Future<void> setShowOnboarding() async {
    await PreferencesUtils.setBool(PreferencesKeys.showOnboarding.name, true);
  }

  Future<bool> getShowOnboarding() async {
    return await PreferencesUtils.getBool(PreferencesKeys.showOnboarding.name);
  }
}
