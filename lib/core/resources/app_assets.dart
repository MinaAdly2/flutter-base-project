class AppAssets {
  const AppAssets._();

  static const String _imagesPath = 'assets/images';
  static const String _logosPath = 'assets/logos';
  static const String _iconsPath = 'assets/icons';
  static const String _localePath = 'assets/locale';

  static String localeFile(String languageCode) =>
      '$_localePath/$languageCode.json';
}
