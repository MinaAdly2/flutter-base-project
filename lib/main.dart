import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/locale/app_localization.dart';
import 'package:flutter_base_project/core/locale/locale_cubit.dart';
import 'package:flutter_base_project/core/locale/locale_repository.dart';
import 'package:flutter_base_project/core/preferences/preferences_manager.dart';
import 'package:flutter_base_project/features/localization_example/localization_example_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LocaleCubit(
        LocaleRepository(preferenceManager: PreferencesManager()),
      ),
      child: BlocBuilder<LocaleCubit, Locale>(
        builder: (context, locale) {
          return MaterialApp(
            title: 'Flutter Demo',
            theme: ThemeData(
              colorScheme: .fromSeed(seedColor: Colors.deepPurple),
            ),
            locale: locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: const LocalizationExampleScreen(),
          );
        },
      ),
    );
  }
}
