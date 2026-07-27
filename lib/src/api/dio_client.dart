import 'package:dio/dio.dart';
import '../config/app_config.dart';

class DioClient {
  late final Dio _dio;

  DioClient() {
    _dio = Dio(BaseOptions(
      baseUrl: AppConfig.apiUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
    ));

    // TODO: Add interceptors for auth tokens (JWT deferred to next phase)
    // _dio.interceptors.add(AuthInterceptor());
  }

  Dio get dio => _dio;
}
