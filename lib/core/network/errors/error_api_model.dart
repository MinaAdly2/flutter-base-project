import 'package:dio/dio.dart';
import 'package:flutter_base_project/core/network/errors/error_api_helper.dart';
import 'package:flutter_base_project/core/network/errors/locale_dio_exceptions.dart';
import 'package:flutter_base_project/core/utils/build_type.dart';

class ErrorApiModel {
  final bool isMessageLocalizationKey;
  final String message;
  final int code;
  ErrorApiModel({
    required this.isMessageLocalizationKey,
    required this.message,
    required this.code,
  });

  factory ErrorApiModel.fromDioError(DioException dioError) {
    late int codeError;
    switch (dioError.type) {
      case DioExceptionType.cancel:
        codeError = 1001;
        break;
      case DioExceptionType.connectionTimeout:
        codeError = 1002;
        break;
      case DioExceptionType.receiveTimeout:
        codeError = 1003;
        break;
      case DioExceptionType.badResponse:
        // use code from 1004 - 1010
        codeError = ErrorApiHelper.handleResponseErrorCode(
          dioError.response?.statusCode,
        );
        break;
      case DioExceptionType.sendTimeout:
        codeError = 1011;
        break;
      case DioExceptionType.badCertificate:
        codeError = 1013;
        break;
      case DioExceptionType.connectionError:
        codeError = 1012;
        break;
      case DioExceptionType.unknown:
        if (dioError.message?.contains("SocketException") ?? false) {
          codeError = 1012;
          break;
        }
        codeError = 1014;
        break;
      case DioExceptionType.transformTimeout:
        codeError = 1003;
        break;
    }

    // Prefer the backend message (e.g. "Email already taken") when it exists
    final String? serverMessage = dioError.type == DioExceptionType.badResponse
        ? ErrorApiHelper.extractServerMessage(dioError.response?.data)
        : null;
    if (serverMessage != null) {
      return ErrorApiModel(
        code: codeError,
        isMessageLocalizationKey: false,
        message: serverMessage,
      );
    }

    return ErrorApiModel(
      code: codeError,
      isMessageLocalizationKey: true,
      message: LocaleDioExceptions.getLocaleMessage(codeError),
    );
  }
  factory ErrorApiModel.identifyError({required dynamic error}) {
    ErrorApiModel errorApiModel;
    if (error is DioException) {
      errorApiModel = ErrorApiModel.fromDioError(error);
    } else if (error is TypeError && isDebugMode()) {
      String? stackTrace = "";
      stackTrace = error.stackTrace.toString();
      errorApiModel = ErrorApiModel(
        code: 1015,
        message: ErrorApiHelper.formErrorMessage(error.toString(), stackTrace),
        isMessageLocalizationKey: false,
      );
    } else {
      errorApiModel = ErrorApiModel(
        code: 1014,
        message: LocaleDioExceptions.getLocaleMessage(1014),
        isMessageLocalizationKey: true,
      );
    }
    return errorApiModel;
  }

  factory ErrorApiModel.fromLoginJson(DioException error) {
    final String? serverMessage = ErrorApiHelper.extractServerMessage(
      error.response?.data,
    );
    // No response / no message (timeout, no internet ...) -> generic mapping
    if (serverMessage == null) return ErrorApiModel.fromDioError(error);
    return ErrorApiModel(
      code: error.response?.statusCode ?? 1007,
      message: serverMessage,
      isMessageLocalizationKey: false,
    );
  }
}
