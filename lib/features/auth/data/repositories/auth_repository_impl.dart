// ignore_for_file: dangling_library_doc_comments

/// Repository implementation for authentication operations.
///
/// Bridges the domain layer ([AuthRepository]) to the data layer via
/// [RemoteAuthDataSource]. Maps DTOs to entities on success and exceptions
/// to failures from core/errors/failures.dart.
import 'package:despensia_mobile/core/errors/failures.dart';
import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:despensia_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:despensia_mobile/features/auth/data/datasources/remote_auth_data_source.dart';

/// Data-layer implementation of the [AuthRepository] contract.
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({required RemoteAuthDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final RemoteAuthDataSource _remoteDataSource;

  @override
  Future<Result<UserEntity>> login(String email, String password) async {
    try {
      final dto = await _remoteDataSource.login(email, password);
      return Result.success(
        UserEntity(userId: dto.userId, name: dto.name),
      );
    } catch (e) {
      // The data source throws Failure subclasses directly.
      if (e is Failure) {
        return Result.failure(e);
      }

      // Wrap unexpected exceptions as AppFailure.
      return Result.failure(_toFailure(e));
    }
  }

  @override
  Future<Result<UserEntity>> register(String email, String password) async {
    try {
      final dto = await _remoteDataSource.register(email, password);
      return Result.success(
        UserEntity(userId: dto.userId, name: dto.name),
      );
    } catch (e) {
      if (e is Failure) {
        return Result.failure(e);
      }

      return Result.failure(_toFailure(e));
    }
  }

  /// Convert an unexpected exception into a [Failure].
  static Failure _toFailure(dynamic error) => AppFailure(
        'Unexpected failure: $error',
      );
}
