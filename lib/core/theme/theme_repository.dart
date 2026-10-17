import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/preferences/preferences_manager.dart';

abstract class BaseThemeRepository {
  Future<void> saveThemeMode(ThemeMode themeMode);
  Future<ThemeMode> getThemeMode();
}

class ThemeRepository implements BaseThemeRepository {
  final PreferencesManager preferenceManager;

  const ThemeRepository({required this.preferenceManager});

  @override
  Future<void> saveThemeMode(ThemeMode themeMode) async {
    await preferenceManager.setThemeMode(themeMode.name);
  }

  @override
  Future<ThemeMode> getThemeMode() async {
    final savedThemeMode = await preferenceManager.getThemeMode();
    return ThemeMode.values.firstWhere(
      (mode) => mode.name == savedThemeMode,
      orElse: () => ThemeMode.system,
    );
  }
}
