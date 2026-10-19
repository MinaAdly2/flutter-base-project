import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/locale/app_localization.dart';
import 'package:flutter_base_project/core/locale/locale_cubit.dart';
import 'package:flutter_base_project/core/locale/locale_repository.dart';
import 'package:flutter_base_project/core/preferences/preferences_manager.dart';
import 'package:flutter_base_project/core/resources/app_constants.dart';
import 'package:flutter_base_project/core/router/app_router.dart';
import 'package:flutter_base_project/core/theme/app_theme.dart';
import 'package:flutter_base_project/core/theme/theme_cubit.dart';
import 'package:flutter_base_project/core/theme/theme_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final preferencesManager = PreferencesManager();

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => LocaleCubit(
            LocaleRepository(preferenceManager: preferencesManager),
          ),
        ),
        BlocProvider(
          create: (_) => ThemeCubit(
            ThemeRepository(preferenceManager: preferencesManager),
          ),
        ),
      ],
      child: ScreenUtilInit(
        designSize: AppConstants.designSize,
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, _) {
          return MaterialApp.router(
            title: 'Flutter Demo',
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
          );
        },
      ),
    );
  }
}
