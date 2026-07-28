import 'package:despensia_mobile/core/errors/failures.dart';
import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:despensia_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Mock implementation for local development.
///
/// Simulates successful login and registration without calling the backend API.
/// This is controlled by [AppConfig.useMockAuth] — when enabled, this repository
/// always returns success with a synthetic user entity.
///
/// TODO: Replace or remove once real JWT auth is implemented on the server side.
class MockAuthRepository implements AuthRepository {
  static const _mockUserId = 'dev-mock-user-001';
  static const _mockName = 'Dev User (Mock)';

  @override
  Future<Result<UserEntity>> login(String email, String password) async {
    // Simulate a small delay to match real API behavior.
    await Future.delayed(const Duration(milliseconds: 500));
    return Result.success(
      const UserEntity(userId: _mockUserId, name: _mockName),
    );
  }

  @override
  Future<Result<UserEntity>> register(String email, String password) async {
    // Simulate a small delay to match real API behavior.
    await Future.delayed(const Duration(milliseconds: 500));
    return Result.success(
      const UserEntity(userId: _mockUserId, name: _mockName),
    );
  }
}
