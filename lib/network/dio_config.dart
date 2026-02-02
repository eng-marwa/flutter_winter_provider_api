import 'package:dio/dio.dart';
import 'package:flutter_winter_provider_api/network/api_constants.dart';

class DioConfig {
  DioConfig._();

  static Dio getDio() {
    Dio dio = Dio()
      ..options.baseUrl = ApiConstants.baseUrl
      ..options.connectTimeout = const Duration(seconds: 10)
      ..options.receiveTimeout = const Duration(seconds: 10)
      ..interceptors.add(LogInterceptor(responseBody: true, requestBody: true));
    return dio;
  }
}
