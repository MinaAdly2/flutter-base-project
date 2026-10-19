import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_base_project/core/extensions/string_extension.dart';
import 'package:flutter_base_project/core/locale/app_localization.dart';
import 'package:flutter_base_project/core/network/_base/refresh_token_api_manager.dart';
import 'package:flutter_base_project/core/network/_base/request_form_data_interceptor.dart';
import 'package:flutter_base_project/core/network/api_keys.dart';
import 'package:flutter_base_project/core/network/refresh_token/refresh_token_send_model_api.dart';
import 'package:flutter_base_project/core/preferences/preferences_manager.dart';
import 'package:flutter_base_project/core/utils/build_type.dart';
import 'package:requests_inspector/requests_inspector.dart';

class DioApiManager {
  final PreferencesManager preferenceManager;
  final VoidCallback failToRefreshTokenCallback;
  final bool enableRequestsInspector;

  DioApiManager({
    required this.preferenceManager,
    required this.failToRefreshTokenCallback,
    this.enableRequestsInspector = false,
  });

  final LogInterceptor _logInterceptor = LogInterceptor(
    responseBody: true,
    requestBody: true,
    error: true,
    logPrint: (obj) {
      log(obj.toString());
    },
  );
  final _requestsInspectorInterceptor = RequestsInspectorInterceptor();

  /// Dio instance for public endpoints (login, register, refresh token ...)
  late final Dio dioUnauthorized = Dio(_baseOptions())
    ..interceptors.addAll([
      _localeInterceptor,
      ..._commonInterceptors,
    ]);

  /// Dio instance for endpoints that need the access token
  late final Dio dio = Dio(_baseOptions())
    ..interceptors.addAll([
      _localeInterceptor,
      _authInterceptor,
      ..._commonInterceptors,
    ]);

  List<Interceptor> get _commonInterceptors => [
    if (isDebugMode()) ...[_logInterceptor, RequestFormDataInterceptor()],
    if (enableRequestsInspector) _requestsInspectorInterceptor,
  ];

  BaseOptions _baseOptions() => BaseOptions(
    baseUrl: ApiKeys.baseUrl,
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
        final String? token = await preferenceManager.getAccessToken();
        if (!token.isNullOrEmpty &&
            request.headers[ApiKeys.authorization] == null) {
          request.headers[ApiKeys.authorization] = _bearer(token!);
        }
        return handler.next(request);
      },
      onError: (error, handler) async {
        // Assume 401 stands for token expired
        if (error.response?.statusCode != 401) {
          return handler.next(error);
        }

        final RequestOptions options = error.requestOptions;
        final String? currentToken = await preferenceManager.getAccessToken();

        // Token was already refreshed by a previous queued request -> just retry
        if (!currentToken.isNullOrEmpty &&
            options.headers[ApiKeys.authorization] != _bearer(currentToken!)) {
          options.headers[ApiKeys.authorization] = _bearer(currentToken);
          return _retry(options, handler, error);
        }

        final String? refreshToken = await preferenceManager.getRefreshToken();
        if (refreshToken.isNullOrEmpty) {
          handler.reject(error);
          failToRefreshTokenCallback();
          return;
        }

        await RefreshTokenApiManager(dioUnauthorized).refreshTokenApi(
          RefreshTokenSendModelApi(refreshToken!),
          (refreshTokenWrapper) async {
            final data = refreshTokenWrapper.data;
            if (data == null) {
              handler.reject(error);
              failToRefreshTokenCallback();
              return;
            }
            await preferenceManager.setTokenData(
              data.accessToken,
              data.refreshToken,
              data.expiresIn,
            );
            options.headers[ApiKeys.authorization] = _bearer(data.accessToken);
            await _retry(options, handler, error);
          },
          (errorApiModel) {
            handler.reject(error);
            failToRefreshTokenCallback();
          },
        );
      },
    );
  }

  // Retry with [dioUnauthorized] so a second 401 doesn't re-enter the
  // queued auth interceptor (which would deadlock / loop)
  Future<void> _retry(
    RequestOptions options,
    ErrorInterceptorHandler handler,
    DioException originalError,
  ) async {
    try {
      final response = await dioUnauthorized.fetch(options);
      handler.resolve(response);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) failToRefreshTokenCallback();
      handler.reject(e);
    } catch (_) {
      handler.reject(originalError);
    }
  }

  String _bearer(String token) => '${ApiKeys.keyBearer} $token';
}
