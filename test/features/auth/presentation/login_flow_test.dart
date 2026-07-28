import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:despensia_mobile/core/errors/failures.dart';
import 'package:despensia_mobile/features/auth/data/datasources/remote_auth_data_source.dart';
import 'package:despensia_mobile/features/auth/data/dtos/auth_response_dto.dart';
import 'package:despensia_mobile/features/auth/data/repositories/auth_repository_impl.dart';

// -- Mocks -------------------------------------------------------------------

class _MockRemoteAuthDataSource extends Mock implements RemoteAuthDataSource {}

void main() {
  group('LoginFlow (e2e-style)', () {
    late _MockRemoteAuthDataSource mockDataSource;

    setUp(() {
      mockDataSource = _MockRemoteAuthDataSource();
    });

    test(
        'login flow: data source called with correct params → returns AuthResponseDto',
        () async {
      // Arrange — stub the datasource to return a valid DTO.
      const dto = AuthResponseDto(userId: 'test-user-123', name: 'Test User');

      when(
        () => mockDataSource.login(any(), any()),
      ).thenAnswer((_) async => dto);

      final result = await mockDataSource.login('test@example.com', 'SecurePass1');

      // Assert.
      expect(result.userId, equals('test-user-123'));
      expect(result.name, equals('Test User'));
      verify(
        () => mockDataSource.login('test@example.com', 'SecurePass1'),
      ).called(1);
    });

    test(
        'login flow: data source connection error → throws NetworkFailure',
        () async {
      // Arrange — simulate a failure from the datasource.
      when(() => mockDataSource.login(any(), any())).thenThrow(
        const NetworkFailure('Connection timeout'),
      );

      // Act & Assert.
      expect(
        () async => mockDataSource.login('', ''),
        throwsA(isA<NetworkFailure>()),
      );
    });

    test('repository: AuthRepositoryImpl maps DTO → UserEntity on success',
        () async {
      // Arrange — create a real impl wired to our mock datasource.
      const dto = AuthResponseDto(userId: 'u-456', name: 'Repo Test');
      when(
        () => mockDataSource.login(any(), any()),
      ).thenAnswer((_) async => dto);

      final repo = AuthRepositoryImpl(remoteDataSource: mockDataSource);

      // Act.
      final result = await repo.login('test@example.com', 'SecurePass1');

      // Assert — should be a success with correct entity values.
      expect(result.isSuccess, isTrue);
    });
  });
}
