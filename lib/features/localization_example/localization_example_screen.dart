import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/locale/app_localization.dart';
import 'package:flutter_base_project/core/resources/app_localization_keys.dart';
import 'package:flutter_base_project/core/locale/locale_app.dart';
import 'package:flutter_base_project/core/locale/locale_cubit.dart';
import 'package:flutter_base_project/core/extensions/localization_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LocalizationExampleScreen extends StatelessWidget {
  const LocalizationExampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = AppLocalizations.of(context)?.isRTL() ?? false;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(context.tr(LocalizationKeys.appName)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              context.tr(LocalizationKeys.welcomeMessage),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Text(
              '${context.tr(LocalizationKeys.currentLanguage)}: '
              '${context.tr(isArabic ? LocalizationKeys.arabic : LocalizationKeys.english)}',
            ),
            const SizedBox(height: 32),
            Text(
              context.tr(LocalizationKeys.changeLanguage),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () =>
                        context.read<LocaleCubit>().changeLocale(LocaleApp.en),
                    child: Text(context.tr(LocalizationKeys.english)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () =>
                        context.read<LocaleCubit>().changeLocale(LocaleApp.ar),
                    child: Text(context.tr(LocalizationKeys.arabic)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
