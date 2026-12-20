import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../constants/app_constants.dart';
import '../utils/logger.dart';

/// Dio 封装：统一基础地址、超时、拦截器与错误处理。
class DioClient {
  DioClient({Dio? dio}) : _dio = dio ?? Dio();

  final Dio _dio;

  Dio get instance => _dio;

  void init() {
    _dio.options
      ..baseUrl = AppConstants.baseUrl
      ..connectTimeout = const Duration(seconds: AppConstants.connectTimeout)
      ..receiveTimeout = const Duration(seconds: AppConstants.receiveTimeout)
      ..headers = {'Content-Type': 'application/json'};

    if (kDebugMode) {
      _dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          logPrint: (object) => Logger.info(object.toString()),
        ),
      );
    }
  }

  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    return _dio.get(path, queryParameters: queryParameters);
  }

  Future<Response<dynamic>> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    return _dio.post(path, data: data, queryParameters: queryParameters);
  }
}
