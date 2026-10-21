import 'package:flutter_base_project/core/locale/locale_cubit.dart';
import 'package:flutter_base_project/core/locale/locale_repository.dart';
import 'package:flutter_base_project/core/network/base/dio_api_manager.dart';
import 'package:flutter_base_project/core/preferences/preferences_manager.dart';
import 'package:flutter_base_project/core/theme/theme_cubit.dart';
import 'package:flutter_base_project/core/theme/theme_repository.dart';
import 'package:flutter_base_project/flavor_config/app_config_utils.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupDependencyInjection() {
  // Storage
  getIt.registerLazySingleton<PreferencesManager>(() => PreferencesManager());

  // Network
  getIt.registerLazySingleton<DioApiManager>(
    () => DioApiManager(
      preferenceManager: getIt(),
      enableRequestsInspector: AppConfigUtils.enableRequestsInspector,
      failToRefreshTokenCallback: () async {
        await getIt<PreferencesManager>().clearData();
        // TODO: Navigate to login screen once it exists
      },
    ),
  );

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
