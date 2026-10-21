import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_base_project/core/extensions/string_extension.dart';
import 'package:flutter_base_project/core/locale/app_localization.dart';
import 'package:flutter_base_project/core/network/base/refresh_token_api_manager.dart';
import 'package:flutter_base_project/core/network/base/request_form_data_interceptor.dart';
import 'package:flutter_base_project/core/network/api_keys.dart';
import 'package:flutter_base_project/core/network/refresh_token/refresh_token_send_model_api.dart';
import 'package:flutter_base_project/core/network/refresh_token/refresh_token_successful_response.dart';
import 'package:flutter_base_project/core/preferences/preferences_manager.dart';
import 'package:flutter_base_project/flavor_config/app_config_utils.dart';
import 'package:requests_inspector/requests_inspector.dart';

class DioApiManager {
  final PreferencesManager preferenceManager;
  final AsyncCallback failToRefreshTokenCallback;
  final bool enableRequestsInspector;

  DioApiManager({
    required this.preferenceManager,
    required this.failToRefreshTokenCallback,
    this.enableRequestsInspector = false,
  });

  /// Refresh the token this long before it actually expires
  static const Duration _tokenExpiryMargin = Duration(seconds: 30);

  // Shared futures so concurrent callers wait for a single refresh / logout
  Future<String?>? _refreshFuture;
  Future<void>? _logoutFuture;

  final LogInterceptor _logInterceptor = LogInterceptor(
    responseBody: true,
    requestBody: true,
    error: true,
    logPrint: (obj) {
      log(_hideBearerToken(obj.toString()));
    },
  );
  final _requestsInspectorInterceptor = RequestsInspectorInterceptor();

  /// Dio instance for public endpoints (login, register, refresh token ...)
  late final Dio dioUnauthorized = Dio(_baseOptions())
    ..interceptors.addAll([_localeInterceptor, ..._commonInterceptors]);

  /// Dio instance for endpoints that need the access token
  late final Dio dio = Dio(_baseOptions())
    ..interceptors.addAll([
      _localeInterceptor,
      _authInterceptor,
      ..._commonInterceptors,
    ]);

  List<Interceptor> get _commonInterceptors => [
    if (AppConfigUtils.showNetworkLog) ...[
      _logInterceptor,
      RequestFormDataInterceptor(),
    ],
    if (enableRequestsInspector) _requestsInspectorInterceptor,
  ];

  BaseOptions _baseOptions() => BaseOptions(
    baseUrl: AppConfigUtils.baseUrl,
    connectTimeout: ApiKeys.connectTimeout,
    receiveTimeout: ApiKeys.receiveTimeout,
    sendTimeout: ApiKeys.sendTimeout,
    headers: {ApiKeys.accept: ApiKeys.applicationJson},
  );

  InterceptorsWrapper get _localeInterceptor {
    return InterceptorsWrapper(
      onRequest: (request, handler) async {
        final String language = await preferenceManager.getLocale() ?? codeEn;
        request.headers[ApiKeys.locale] = language;
        request.headers[ApiKeys.acceptLanguage] = language;
        return handler.next(request);
      },
    );
  }

  // Queued so that concurrent 401 errors wait for a single refresh call
  QueuedInterceptorsWrapper get _authInterceptor {
    return QueuedInterceptorsWrapper(
      onRequest: (request, handler) async {
        if (request.headers[ApiKeys.authorization] != null) {
          return handler.next(request);
        }

        String? token = await preferenceManager.getAccessToken();
        if (token.isNullOrEmpty) return handler.next(request);

        // Refresh before sending instead of waiting for a 401
        if (await _isTokenExpired()) {
          token = await _refreshToken();
          if (token == null) {
            await _logout();
            return handler.reject(_unauthorizedError(request));
          }
        }

        request.headers[ApiKeys.authorization] = _bearer(token!);
        return handler.next(request);
      },
      onError: (error, handler) async {
        // Assume 401 stands for token expired
        if (error.response?.statusCode != 401) {
          return handler.next(error);
        }

        final RequestOptions options = error.requestOptions;
        final Object? usedAuthorization =
            options.headers[ApiKeys.authorization];

        // Request was sent without a token -> nothing to refresh
        if (usedAuthorization == null) return handler.next(error);

        final String? currentToken = await preferenceManager.getAccessToken();

        // Session was already cleared by a previous failed refresh
        if (currentToken.isNullOrEmpty) return handler.next(error);

        // Token was already refreshed by a previous queued request -> just retry
        if (usedAuthorization != _bearer(currentToken!)) {
          options.headers[ApiKeys.authorization] = _bearer(currentToken);
          return _retry(options, handler);
        }

        final String? newToken = await _refreshToken();
        if (newToken == null) {
          await _logout();
          return handler.next(error);
        }

        options.headers[ApiKeys.authorization] = _bearer(newToken);
        return _retry(options, handler);
      },
    );
  }

  Future<bool> _isTokenExpired() async {
    final DateTime? expiresAt = await preferenceManager.getTokenExpiresAt();
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt.subtract(_tokenExpiryMargin));
  }

  /// Returns the new access token, or null when the refresh failed
  Future<String?> _refreshToken() {
    return _refreshFuture ??= _doRefreshToken().whenComplete(
      () => _refreshFuture = null,
    );
  }

  Future<String?> _doRefreshToken() async {
    final String? refreshToken = await preferenceManager.getRefreshToken();
    if (refreshToken.isNullOrEmpty) return null;

    // Callbacks only capture the result; saving happens below so its errors
    // aren't swallowed by the manager's catchError and treated as a failure
    RefreshTokenSuccessfulResponse? result;
    await RefreshTokenApiManager(dioUnauthorized).refreshTokenApi(
      RefreshTokenSendModelApi(refreshToken!),
      (refreshTokenWrapper) async => result = refreshTokenWrapper.data,
      (errorApiModel) => log('Refresh token failed: ${errorApiModel.message}'),
    );
    final data = result;
    if (data == null) return null;

    await preferenceManager.setTokenData(
      data.accessToken,
      data.refreshToken,
      data.expiresIn,
    );
    return data.accessToken;
  }

  Future<void> _logout() {
    return _logoutFuture ??= failToRefreshTokenCallback().whenComplete(
      () => _logoutFuture = null,
    );
  }

  // Retry with [dioUnauthorized] so a second 401 doesn't re-enter the
  // queued auth interceptor (which would deadlock / loop)
  Future<void> _retry(
    RequestOptions options,
    ErrorInterceptorHandler handler,
  ) async {
    // FormData can only be sent once, so a retry needs a fresh copy
    if (options.data is FormData) {
      options.data = (options.data as FormData).clone();
    }
    try {
      final response = await dioUnauthorized.fetch(options);
      handler.resolve(response);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) await _logout();
      handler.next(e);
    }
  }

  DioException _unauthorizedError(RequestOptions request) {
    return DioException.badResponse(
      statusCode: 401,
      requestOptions: request,
      response: Response(requestOptions: request, statusCode: 401),
    );
  }

  String _bearer(String token) => '${ApiKeys.keyBearer} $token';

  static String _hideBearerToken(String text) => text.replaceAllMapped(
    RegExp('(${ApiKeys.keyBearer}\\s+)\\S+'),
    (match) => '${match[1]}***',
  );
}
