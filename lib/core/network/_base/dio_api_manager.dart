import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_base_project/core/extensions/string_extension.dart';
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

  //  dio instance to request token
  DioApiManager({
    required this.preferenceManager,
    required this.failToRefreshTokenCallback,
    this.enableRequestsInspector = false,
  });

  bool canRefreshToken = true;

  final LogInterceptor _logInterceptor = LogInterceptor(
    responseBody: true,
    requestBody: true,
    error: true,
    logPrint: (obj) {
      log(obj.toString());
    },
  );
  final _requestsInspectorInterceptor = RequestsInspectorInterceptor();

  Dio get dioUnauthorized {
    return DioOptions.dioInstance(optionsUnauthorized)
      ..interceptors.clear()
      ..interceptors.addAll([
        _queuedInterceptorsWrapperUnauthorized,
        if (isDebugMode()) ...[_logInterceptor, RequestFormDataInterceptor()],
        if (enableRequestsInspector) _requestsInspectorInterceptor,
      ]);
  }

  Dio get dio {
    return DioOptions.dioInstance(options)
      ..interceptors.clear()
      ..interceptors.addAll([
        _queuedInterceptorsWrapper,
        if (isDebugMode()) ...[_logInterceptor, RequestFormDataInterceptor()],
        if (enableRequestsInspector) _requestsInspectorInterceptor,
      ]);
  }

  // todo --> handle this in a different class ...
  QueuedInterceptorsWrapper get _queuedInterceptorsWrapper {
    return QueuedInterceptorsWrapper(
      onRequest: (request, handler) async {
        final String language = await preferenceManager.getLocale() ?? "ar";
        if (request.headers[ApiKeys.locale] != language) {
          request.headers[ApiKeys.locale] = language;
        }
        final String? token = await preferenceManager.getAccessToken();
        if (!token.isNullOrEmpty) {
          if (request.headers[ApiKeys.authorization] == null) {
            request.headers[ApiKeys.authorization] =
                '${ApiKeys.keyBearer} $token';
          }
        }
        return handler.next(request);
      },
      onResponse: (e, handler) {
        if (e.statusCode == 200) {
          canRefreshToken = true;
        }
        return handler.next(e);
      },
      onError: (error, handler) async {
        // Assume 401 stands for token expired
        if (error.response?.statusCode == 401 && canRefreshToken) {
          canRefreshToken = false;
          final options = error.response!.requestOptions;
          final String? refreshToken = (await preferenceManager
              .getRefreshToken());
          if (refreshToken == null) {
            handler.reject(error);
            failToRefreshTokenCallback();
            return;
          }
          await RefreshTokenApiManager(dioUnauthorized).refreshTokenApi(
            RefreshTokenSendModelApi(refreshToken),
            (refreshTokenWrapper) async {
              // update token
              await preferenceManager.setTokenData(
                refreshTokenWrapper.data!.accessToken,
                refreshTokenWrapper.data!.refreshToken,
                refreshTokenWrapper.data!.expiresIn,
              );
              options.headers[ApiKeys.authorization] =
                  '${ApiKeys.keyBearer} ${refreshTokenWrapper.data!.accessToken}';
              await dio
                  .fetch(options)
                  .then(
                    (r) => handler.resolve(r),
                    onError: (e) {
                      handler.reject(e);
                    },
                  );
            },
            (errorApiModel) {
              handler.reject(error);
              failToRefreshTokenCallback();
            },
          );
          return;
        }
        return handler.next(error);
      },
    );
  }

  QueuedInterceptorsWrapper get _queuedInterceptorsWrapperUnauthorized {
    return QueuedInterceptorsWrapper(
      onRequest: (request, handler) async {
        final String? language = await preferenceManager.getLocale();
        if (request.headers[ApiKeys.locale] != language) {
          request.headers[ApiKeys.locale] = language ?? "en";
        }
        if (request.headers[ApiKeys.acceptLanguage] != language) {
          request.headers[ApiKeys.acceptLanguage] = language ?? "en";
        }
        return handler.next(request);
      },
    );
  }

  DioOptions options = DioOptions();
  DioOptions optionsUnauthorized = DioOptions();
}

class DioOptions extends BaseOptions {
  @override
  Map<String, dynamic> get headers {
    final Map<String, dynamic> header = {};

    header.putIfAbsent(ApiKeys.accept, () => ApiKeys.applicationJson);

    return header;
  }

  @override
  String get baseUrl => AppConfigUtils.baseUrl;

  static Dio? dio;

  static Dio dioInstance(BaseOptions options) {
    dio ??= Dio(options);

    return dio!;
  }
}
