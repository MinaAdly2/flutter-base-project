import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/theme/theme_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final BaseThemeRepository themeRepository;

  ThemeCubit(this.themeRepository) : super(ThemeMode.system) {
    getSavedThemeMode();
  }

  void getSavedThemeMode() async {
    emit(await themeRepository.getThemeMode());
  }

  void changeThemeMode(ThemeMode themeMode) async {
    if (state == themeMode) return;
    await themeRepository.saveThemeMode(themeMode);
    emit(themeMode);
  }

  bool get isDark => state == ThemeMode.dark;

  void toggleTheme() {
    changeThemeMode(isDark ? ThemeMode.light : ThemeMode.dark);
  }
}
