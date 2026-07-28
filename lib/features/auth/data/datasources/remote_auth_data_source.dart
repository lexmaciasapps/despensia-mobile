// ignore_for_file: dangling_library_doc_comments

/// Remote data source for authentication API calls.
///
/// Depends on [Dio] via constructor injection so that test doubles can be injected
import 'package:dio/dio.dart';
import 'package:despensia_mobile/config/app_config.dart';
import 'package:despensia_mobile/core/errors/failures.dart';
import 'package:despensia_mobile/features/auth/data/dtos/auth_response_dto.dart';
import 'package:despensia_mobile/features/auth/data/dtos/login_request_dto.dart';
import 'package:despensia_mobile/features/auth/data/dtos/register_request_dto.dart';

/// RemoteAuthDataSource handles HTTP-level authentication calls.
class RemoteAuthDataSource {
  RemoteAuthDataSource({required Dio dio}) : _dio = dio;

  final Dio _dio;

  /// Perform login by POSTing to /api/auth/login and returning the DTO response.
  Future<AuthResponseDto> login(String email, String password) async {
    try {
      final response = await _dio.post(
        '${AppConfig.apiUrl}/auth/login',
        data: LoginRequestDto(email: email, password: password).toJson(),
      );

      return AuthResponseDto.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw _mapDioError(e);
    }
  }

  /// Perform registration by POSTing to /api/auth/register and returning the DTO response.
  Future<AuthResponseDto> register(String email, String password) async {
    try {
      final response = await _dio.post(
        '${AppConfig.apiUrl}/auth/register',
        data: RegisterRequestDto(email: email, password: password).toJson(),
      );

      return AuthResponseDto.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw _mapDioError(e);
    }
  }

  /// Convert a [DioException] into an application-level Failure.
  Failure _mapDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const NetworkFailure('Connection timeout');
      case DioExceptionType.unknown:
        return const NetworkFailure('Unknown network error');
      case DioExceptionType.connectionError:
        return const NetworkFailure('No internet connection');
      case DioExceptionType.badResponse:
      case DioExceptionType.badCertificate:
      case DioExceptionType.cancel:
        final statusCode = e.response?.statusCode ?? 0;
        return ServerFailure(e.message ?? 'Bad response', statusCode);
    }
  }
}
