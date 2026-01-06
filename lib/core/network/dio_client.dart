import 'package:dio/dio.dart';
import 'package:untitled/core/error/dio_error_mapper.dart';
import 'package:dartz/dartz.dart';
import 'package:untitled/core/error/failure.dart';

import '../error/network_failures.dart';

class DioClient {
  final Dio dio;

  DioClient(this.dio);

  Future<Either<Failure, T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParams,
    Options? options,
  }) async {
    try {
      final response = await dio.get<T>(
        path,
        queryParameters: queryParams,
        options: options,
      );

      return Right(response.data as T);
    } on DioException catch (e) {
      return Left(DioErrorMapper.map(e));
    } catch (_) {
      return const Left(UnknownFailure('Unexpected error'));
    }
  }

  Future<Either<Failure, T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParams,
    Options? options,
  }) async {
    try {
      final result = await dio.post(
        path,
        data: data,
        queryParameters: queryParams,
        options: options,
      );

      return Right(result.data as T);
    } on DioException catch (e) {
      return Left(DioErrorMapper.map(e));
    } catch (_) {
      return const Left(UnknownFailure('Unexpected error'));
    }
  }
}
