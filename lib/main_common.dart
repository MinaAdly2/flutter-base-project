import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/bloc/app_bloc_observer.dart';
import 'package:flutter_base_project/core/di/dependency_injection.dart';
import 'package:flutter_base_project/core/extensions/localization_extension.dart';
import 'package:flutter_base_project/core/locale/app_localization.dart';
import 'package:flutter_base_project/core/locale/locale_cubit.dart';
import 'package:flutter_base_project/core/locale/localization_keys.dart';
import 'package:flutter_base_project/core/resources/app_constants.dart';
import 'package:flutter_base_project/core/router/app_router.dart';
import 'package:flutter_base_project/core/theme/app_theme.dart';
import 'package:flutter_base_project/core/theme/theme_cubit.dart';
import 'package:flutter_base_project/flavor_config/app_config_utils.dart';
import 'package:flutter_base_project/flavor_config/base_flavor_config.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_flavor/flutter_flavor.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:requests_inspector/requests_inspector.dart';

void mainCommon(BaseFlavorConfig flavorConfig) async {
  flavorConfig.setFlavorConfig();
  WidgetsFlutterBinding.ensureInitialized();

  setupDependencyInjection();
  if (AppConfigUtils.showBlocLog) Bloc.observer = const AppBlocObserver();
  runApp(
    RequestsInspector(
      enabled: AppConfigUtils.enableRequestsInspector,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<LocaleCubit>()),
        BlocProvider(create: (_) => getIt<ThemeCubit>()),
      ],
      child: ScreenUtilInit(
        designSize: AppConstants.designSize,
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, _) {
          return MaterialApp.router(
            onGenerateTitle: (context) => context.tr(LocalizationKeys.appName),
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: context.watch<ThemeCubit>().state,
            locale: context.watch<LocaleCubit>().state,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            routerConfig: AppRouter.router,
            builder: (context, child) => AppConfigUtils.onProduction
                ? child!
                : FlavorBanner(child: child),
          );
        },
      ),
    );
  }
}

/// Build commands per flavor
///
/// development:
///   flutter build apk --flavor development --target lib/main_development.dart
///   flutter build appbundle --flavor development --target lib/main_development.dart
///   flutter build ipa --flavor development --target lib/main_development.dart
///
/// staging:
///   flutter build apk --flavor staging --target lib/main_staging.dart
///   flutter build appbundle --flavor staging --target lib/main_staging.dart
///   flutter build ipa --flavor staging --target lib/main_staging.dart
///
/// production:
///   flutter build apk --flavor production --target lib/main_production.dart
///   flutter build appbundle --flavor production --target lib/main_production.dart
///   flutter build ipa --flavor production --target lib/main_production.dart
