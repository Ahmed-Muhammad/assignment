import 'package:dio/dio.dart';
import 'package:gazzer_assesment/core/utils/app_logger.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

Dio createDio() {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: const {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  dio.interceptors.addAll([
    PrettyDioLogger(),
    InterceptorsWrapper(
      onError: (DioException error, ErrorInterceptorHandler handler) {
        logError('DioException: ${error.message}', error.stackTrace, error);
        handler.next(error);
      },
    ),
  ]);

  return dio;
}
