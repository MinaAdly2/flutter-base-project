class ApiKeys {
  const ApiKeys._();

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // Headers
  static const String accept = "Accept";
  static const String applicationJson = "application/json";
  static const String authorization = "Authorization";
  static const String keyBearer = "Bearer";
  static const String locale = "locale";
  static const String acceptLanguage = "Accept-Language";

  // URLs
  // todo --> replace with the real api base url
  static const String baseUrl = "https://api.example.com/";

  static const String refreshTokenUrl = "auth/refresh";
}
