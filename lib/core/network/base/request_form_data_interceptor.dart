import 'dart:developer';

import 'package:dio/dio.dart';

class RequestFormDataInterceptor extends Interceptor {
  RequestFormDataInterceptor();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.data is FormData) {
      final formData = options.data as FormData;
      log("Request Form Data: ${formData.fields}");
      if (formData.files.isNotEmpty) {
        log(
          "Request Form Files: "
          "${formData.files.map((file) => '${file.key}: ${file.value.filename}').toList()}",
        );
      }
    }
    handler.next(options);
  }
}
