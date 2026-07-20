import 'package:dio/dio.dart';

Dio dio() {
  Dio dio = Dio();
  dio.options.baseUrl = 'https://eslampharmacy.com/api/';
  dio.options.connectTimeout = Duration(seconds: 10);
  dio.options.validateStatus = (status) {
    return status! < 499;
  };
  dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  return dio;
}
