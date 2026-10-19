import 'package:flutter_base_project/core/extensions/string_extension.dart';
import 'package:flutter_base_project/core/network/errors/error_api_model.dart';

class ErrorApiHelper {
  static int handleResponseErrorCode(int? statusCoder) {
    switch (statusCoder) {
      case 400:
        return 1004;
      case 401:
        return 1005;
      case 403:
        return 1006;
      case 404:
        return 1007;
      case 422:
        return 1016;
      case 429:
        return 1017;
      case 500:
        return 1008;
      case 502:
        return 1009;
      case 503:
        return 1018;
      default:
        return 1010;
    }
  }

  /// Message sent by the backend in the error body, if any
  static String? extractServerMessage(dynamic data) {
    if (data is! Map) return null;
    final message = data['message'];
    if (message is String && message.trim().isNotEmpty) return message;
    return null;
  }

  static String formErrorMessage(String message, String? stackTrace) {
    if (stackTrace.isNullOrEmpty) {
      return message;
    } else {
      return message.concatenateColumn.concatenateNewline + stackTrace!;
    }
  }

  static bool dataHaveEmailOrNumbersError(ErrorApiModel errorApiModel) {
    return errorApiModel.code == 1020;
  }
}
