import 'package:dio/dio.dart';
import 'package:gazzer_assesment/core/errors/failures.dart';

Failure handleApiError(Object error) {
  if (error is DioException) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutFailure();
      case DioExceptionType.connectionError:
        return const NetworkFailure();
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode ?? 0;
        final message = (error.response?.data is Map) ? error.response?.data['message'] as String? : null;
        final finalMessage = message ?? 'Server error ($statusCode)';

        if (statusCode == 401 || statusCode == 403) {
          return UnauthorizedFailure(finalMessage);
        } else if (statusCode == 404) {
          return NotFoundFailure(finalMessage);
        } else {
          return ServerFailure(finalMessage);
        }
      default:
        return UnknownFailure(error.message ?? 'Unknown network error');
    }
  }
  return const UnknownFailure();
}
