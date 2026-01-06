import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:untitled/core/env/env.dart';
import 'package:untitled/core/network/dio_client.dart';
import 'package:untitled/core/network/interceptors/dio_interceptors.dart';
import 'package:untitled/core/network/interceptors/refresh_token_interceptor.dart';
import 'package:untitled/core/storage/secure_storage.dart';
import 'package:untitled/core/storage/secure_storage_impl.dart';

import '../storage/token_storage.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Dio
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: Env.config.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {},
      ),
    );

    dio.interceptors.addAll([
      authInterceptor(
        getToken: () async {
          // get token from secure storage
          return null;
        },
      ),
    ]);

    dio.interceptors.add(sl<RefreshTokenInterceptor>());

    if (Env.config.enableLogging) {
      dio.interceptors.add(loggerInterceptor());
    }

    return dio;
  });

  sl.registerLazySingleton(
        () => RefreshTokenInterceptor(
      dio: sl<Dio>(),
      tokenStorage: sl<TokenStorage>(),
    ),
  );


  sl.registerLazySingleton(() => DioClient(sl()));

  sl.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );

  sl.registerLazySingleton<SecureStorage>(() => SecureStorageImpl(sl()));

  sl.registerLazySingleton(() => TokenStorage(sl()));
}
