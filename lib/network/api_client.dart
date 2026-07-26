import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'api_config.dart';
import 'api_exceptions.dart';
import 'api_logger.dart';
import 'interceptors/api_interceptor.dart';
import 'interceptors/retry_interceptor.dart';

enum RequestMethod { get, post, put, delete, patch }

class ApiClient {
  static ApiClient? _instance;
  final bool _isDebug = kDebugMode;
  late final Dio _dio;

  Dio get dio => _dio;

  ApiClient._internal({String? baseUrl, Map<String, String>? headers}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl ?? ApiConfig.baseUrl,
        headers: headers ?? ApiConfig.defaultHeaders,
        connectTimeout: ApiConfig.connectTimeout,
        receiveTimeout: ApiConfig.receiveTimeout,
        sendTimeout: ApiConfig.receiveTimeout,
      ),
    );
    _dio.interceptors.addAll([
      if (_isDebug) ApiLogger(),
      ApiInterceptor(dio: _dio),
      RetryInterceptor(dio: _dio),
    ]);
  }

  factory ApiClient({String? baseUrl, Map<String, String>? headers}) {
    _instance ??= ApiClient._internal(baseUrl: baseUrl, headers: headers);
    return _instance!;
  }

  static ApiClient get instance => _instance ??= ApiClient._internal();

  Future<dynamic> request({
    required String path,
    required RequestMethod method,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    bool showLoader = false,
  }) async {
    try {
      if (showLoader) EasyLoading.show();

      Response response;
      switch (method) {
        case RequestMethod.get:
          response = await _dio.get(path, queryParameters: queryParameters, options: options);
          break;
        case RequestMethod.post:
          response = await _dio.post(path, data: data, queryParameters: queryParameters, options: options);
          break;
        case RequestMethod.put:
          response = await _dio.put(path, data: data, queryParameters: queryParameters, options: options);
          break;
        case RequestMethod.delete:
          response = await _dio.delete(path, data: data, queryParameters: queryParameters, options: options);
          break;
        case RequestMethod.patch:
          response = await _dio.patch(path, data: data, queryParameters: queryParameters, options: options);
          break;
      }

      if (EasyLoading.isShow) EasyLoading.dismiss();

      if (response.data != null) {
        return response.data;
      } else {
        throw const ApiException(message: "Server returned empty response");
      }
    } on DioException catch (e) {
      if (EasyLoading.isShow) EasyLoading.dismiss();
      throw ApiException.fromDioException(e);
    } catch (e) {
      if (EasyLoading.isShow) EasyLoading.dismiss();
      throw ApiException(message: e.toString());
    }
  }
}
