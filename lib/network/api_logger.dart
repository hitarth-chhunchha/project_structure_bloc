import 'package:dio/dio.dart';

import '../core/utils/logger_utils.dart';

class ApiLogger extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    logger.w("🟦🟦🟦 API REQUEST 🟦🟦🟦");
    logger.w("URL → ${options.baseUrl}${options.path}");
    logger.w("METHOD → ${options.method}");
    logger.w("HEADERS → ${options.headers}");
    logger.w("BODY → ${options.data}");
    logger.w("🟦🟦🟦 END REQUEST 🟦🟦🟦");

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.i("🟩🟩🟩 API RESPONSE 🟩🟩🟩");
    logger.i("URL → ${response.requestOptions.uri}");
    logger.i("STATUS → ${response.statusCode}");
    logger.i("DATA → ${response.data}");
    logger.i("🟩🟩🟩 END RESPONSE 🟩🟩🟩");
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    logger.e("🟥🟥🟥 API ERROR 🟥🟥🟥");
    logger.e("URL → ${err.requestOptions.uri}");
    logger.e("STATUS → ${err.response?.statusCode}");
    logger.e("MESSAGE → ${err.message}");
    logger.e("ERROR DATA → ${err.response?.data}");
    logger.e("🟥🟥🟥 END ERROR 🟥🟥🟥");
    super.onError(err, handler);
  }
}
