import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';


InterceptorsWrapper authInterceptor({required Future<String?> Function() getToken}){
  return InterceptorsWrapper(
    onRequest: (options, handler) async {
      final token = await getToken();
      if(token != null){
        options.headers['Authorization'] = "Bearer $token";
      }
      handler.next(options);
    }
  );
}

Interceptor loggerInterceptor(){
  return PrettyDioLogger(
    requestHeader: true,
    requestBody: true,
    responseBody: true,
    error: true,
    compact: true
  );
}