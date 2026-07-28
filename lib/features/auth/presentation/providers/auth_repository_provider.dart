import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:despensia_mobile/config/app_config.dart';
import 'package:despensia_mobile/features/auth/data/datasources/remote_auth_data_source.dart';
import 'package:despensia_mobile/features/auth/data/repositories/mock_auth_repository.dart';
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

/// Provides the [AuthRepository] implementation based on AppConfig.useMockAuth.
///
/// When `AppConfig.useMockAuth` is true (development mode), returns a mock that
/// simulates successful login/register without calling the backend API.
///
/// TODO: Remove this conditional once real JWT auth is implemented and deployed.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  if (AppConfig.useMockAuth) {
    return MockAuthRepository();
  }

  final dio = ref.watch(dioProvider);
  final dataSource = RemoteAuthDataSource(dio: dio);
  return AuthRepositoryImpl(remoteDataSource: dataSource);
});
