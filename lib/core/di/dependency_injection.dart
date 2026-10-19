import 'package:flutter_base_project/core/locale/locale_cubit.dart';
import 'package:flutter_base_project/core/locale/locale_repository.dart';
import 'package:flutter_base_project/core/preferences/preferences_manager.dart';
import 'package:flutter_base_project/core/theme/theme_cubit.dart';
import 'package:flutter_base_project/core/theme/theme_repository.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupDependencyInjection() {
  // Storage
  getIt.registerLazySingleton<PreferencesManager>(() => PreferencesManager());

  // Locale
  getIt.registerLazySingleton<BaseLocaleRepository>(
    () => LocaleRepository(preferenceManager: getIt()),
  );
  getIt.registerFactory<LocaleCubit>(() => LocaleCubit(getIt()));

  // Theme
  getIt.registerLazySingleton<BaseThemeRepository>(
    () => ThemeRepository(preferenceManager: getIt()),
  );
  getIt.registerFactory<ThemeCubit>(() => ThemeCubit(getIt()));
}
