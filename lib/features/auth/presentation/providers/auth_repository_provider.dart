import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:despensia_mobile/config/app_config.dart';
import 'package:despensia_mobile/features/auth/data/datasources/remote_auth_data_source.dart';
import 'package:despensia_mobile/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:despensia_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Provides a [Dio] instance configured with the app's base URL and timeouts.
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: '${AppConfig.apiUrl}/',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
    ),
  );

  // Auth interceptor placeholder — no-op until JWT phase arrives.
  // dio.interceptors.add(AuthInterceptor());

  return dio;
});

/// Provides the [AuthRepository] implementation wired with Dio and RemoteAuthDataSource.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final dio = ref.watch(dioProvider);
  final dataSource = RemoteAuthDataSource(dio: dio);
  return AuthRepositoryImpl(remoteDataSource: dataSource);
});
