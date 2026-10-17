import 'package:flutter/material.dart';
import 'package:flutter_base_project/core/locale/app_localization.dart';

extension LocalizationExtension on BuildContext {
  /// Usage: `context.tr(LocalizationKeys.appName)`
  String tr(String key) => AppLocalizations.of(this)?.translate(key) ?? key;
}
