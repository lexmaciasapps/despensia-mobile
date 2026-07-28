// Task T16+T17: Tests for AuthRepositoryImpl.
import 'package:flutter_test/flutter_test.dart';
import 'package:despensia_mobile/core/errors/failures.dart';
import 'package:despensia_mobile/features/auth/data/datasources/remote_auth_data_source.dart';
import 'package:despensia_mobile/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:despensia_mobile/features/auth/data/dtos/auth_response_dto.dart';
import 'package:mocktail/mocktail.dart';

class MockRemoteAuthDataSource extends Mock implements RemoteAuthDataSource {}

void main() {
  late AuthRepositoryImpl repository;
  late MockRemoteAuthDataSource mockDataSource;

  setUp(() {
    mockDataSource = MockRemoteAuthDataSource();
    repository = AuthRepositoryImpl(remoteDataSource: mockDataSource);
  });

  group('login()', () {
    test('maps successful DTO to Success<UserEntity> with correct entity',
        () async {
      when(
        () => mockDataSource.login(any(), any()),
      ).thenAnswer((_) async => _makeDto('u-10', 'LoginName'));

      final result = await repository.login('test@example.com', 'secret');

      expect(result.isSuccess, isTrue);
      expect(result.value!.userId, 'u-10');
      expect(result.value!.name, 'LoginName');
    });

    test('maps NetworkFailure to FailureResult on network error', () async {
      when(
        () => mockDataSource.login(any(), any()),
      ).thenThrow(const NetworkFailure('timeout'));

      final result = await repository.login('test@example.com', 'secret');

      expect(result.isFailure, isTrue);
    });

    test('maps ServerFailure to FailureResult on server error', () async {
      when(
        () => mockDataSource.login(any(), any()),
      ).thenThrow(const ServerFailure('Unauthorized', 401));

      final result = await repository.login('test@example.com', 'secret');

      expect(result.isFailure, isTrue);
    });
  });

  group('register()', () {
    test('maps successful DTO to Success<UserEntity> with correct entity',
        () async {
      when(
        () => mockDataSource.register(any(), any()),
      ).thenAnswer((_) async => _makeDto('u-20', 'RegName'));

      final result = await repository.register('new@example.com', 'pass123');

      expect(result.isSuccess, isTrue);
      expect(result.value!.userId, 'u-20');
      expect(result.value!.name, 'RegName');
    });

    test('maps NetworkFailure to FailureResult on network error', () async {
      when(
        () => mockDataSource.register(any(), any()),
      ).thenThrow(const NetworkFailure('timeout'));

      final result = await repository.register('new@example.com', 'pass123');

      expect(result.isFailure, isTrue);
    });

    test('maps ServerFailure to FailureResult on server error', () async {
      when(
        () => mockDataSource.register(any(), any()),
      ).thenThrow(const ServerFailure('Conflict', 409));

      final result = await repository.register('new@example.com', 'pass123');

      expect(result.isFailure, isTrue);
    });
  });
}

AuthResponseDto _makeDto(String userId, String name) => AuthResponseDto(
      userId: userId,
      name: name,
    );
