import 'package:dio/dio.dart';

class DioFactory {
  static Dio createDio() {
    final dio = Dio();

    dio.options
      ..connectTimeout = const Duration(seconds: 20)
      ..receiveTimeout = const Duration(seconds: 20)
       ..headers = {
        'Content-Type': 'application/x-www-form-urlencoded',
      };

    dio.interceptors.add(LogInterceptor(
      request: true,
      requestBody: true,
      responseBody: true,
      error: true,
    ));

    return dio;
  }
}
