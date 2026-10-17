import 'package:flutter_base_project/core/locale/app_localization.dart';

enum LocaleApp {
  en,
  ar;

  String mapToApiKey() {
    switch (this) {
      case LocaleApp.en:
        return "english";
      case LocaleApp.ar:
        return "arabic";
    }
  }

  String mapToPreferenceKey() {
    switch (this) {
      case LocaleApp.en:
        return codeEn;
      case LocaleApp.ar:
        return codeAr;
    }
  }

  static LocaleApp fromStringKey(String key) {
    switch (key) {
      case codeAr:
        return LocaleApp.ar;
      default:
        return LocaleApp.en;
    }
  }
}
