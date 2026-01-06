import 'package:dio/dio.dart';
import '../../storage/token_storage.dart';

class RefreshTokenInterceptor extends Interceptor {
  final Dio dio;
  final TokenStorage tokenStorage;

  bool _isRefreshing = false;
  final List<void Function()> _retryQueue = [];

  RefreshTokenInterceptor({required this.dio, required this.tokenStorage});

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final statusCode = err.response?.statusCode;

    if (statusCode == 401 && !_isRefreshRequest(err.requestOptions)) {
      final requestOptions = err.requestOptions;

      if (_isRefreshing) {
        // Queue request
        await Future<void>(() {
          _retryQueue.add(() async {
            final response = await _retry(requestOptions);
            handler.resolve(response);
          });
        });
        return;
      }

      _isRefreshing = true;

      try {
        await _refreshToken();

        // Retry original request
        final response = await _retry(requestOptions);
        handler.resolve(response);

        // Retry queued requests
        for (final retry in _retryQueue) {
          retry();
        }
        _retryQueue.clear();
      } catch (_) {
        await tokenStorage.clear();
        handler.reject(err);
      } finally {
        _isRefreshing = false;
      }
    } else {
      handler.reject(err);
    }
  }

  bool _isRefreshRequest(RequestOptions options) {
    return options.path.contains('/auth/refresh');
  }

  Future<void> _refreshToken() async {
    final refreshToken = await tokenStorage.getRefreshToken();

    if (refreshToken == null) {
      throw Exception('No refresh token');
    }

    final response = await dio.post(
      '/auth/refresh',
      data: {'refresh_token': refreshToken},
    );

    final newAccessToken = response.data['access_token'];
    final newRefreshToken = response.data['refresh_token'];

    await tokenStorage.saveAccessToken(newAccessToken);
    await tokenStorage.saveRefreshToken(newRefreshToken);
  }

  Future<Response> _retry(RequestOptions requestOptions) {
    final options = Options(
      method: requestOptions.method,
      headers: requestOptions.headers,
    );

    return dio.request(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: options,
    );
  }
}
