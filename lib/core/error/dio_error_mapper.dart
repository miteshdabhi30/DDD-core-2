import 'package:dio/dio.dart';
import 'failure.dart';
import 'network_failures.dart';

class DioErrorMapper {
  static Failure map(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutFailure('Connection timeout');

      case DioExceptionType.connectionError:
        return const NetworkFailure('No internet connection');

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;

        if (statusCode == 401) {
          return const UnauthorizedFailure('Unauthorized');
        }

        return ServerFailure(
          error.response?.data['message']?.toString() ??
              'Server error',
        );

      default:
        return const UnknownFailure('Unexpected error');
    }
  }
}
