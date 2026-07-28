// Task T13b: Tests for RegisterUseCase.
import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:despensia_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:despensia_mobile/features/auth/domain/usecases/register_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late RegisterUseCase usecase;
  late MockAuthRepository mockRepo;

  setUp(() {
    mockRepo = MockAuthRepository();
    usecase = RegisterUseCase(mockRepo);
  });

  group('RegisterUseCase', () {
    // --- Validation failures (fail-fast, repo never called) ---

    test('returns failure when email is invalid', () async {
      final result = await usecase.call('not-an-email', 'Pass1word');
      expect(result.isFailure, isTrue);
      verifyNever(() => mockRepo.register(any(), any()));
    });

    test(
        'returns failure when password does not meet strength requirements',
        () async {
      final result = await usecase.call('valid@email.com', 'weak');
      expect(result.isFailure, isTrue);
      verifyNever(() => mockRepo.register(any(), any()));
    });

    // --- Success path (repo called correctly) ---

    test('calls repository.register with correct params on valid input',
        () async {
      const user = UserEntity(userId: 'u1', name: 'Carol');
      when(
        () => mockRepo.register(any(), any()),
      ).thenAnswer((_) async => Result.success(user));

      final result = await usecase.call('carol@example.com', 'SecurePass1');

      expect(result.isSuccess, isTrue);
      verify(() => mockRepo.register('carol@example.com', 'SecurePass1'))
          .called(1);
    });

    test('returns the user from repository on success', () async {
      const expected = UserEntity(userId: 'u99', name: 'Dave');
      when(
        () => mockRepo.register(any(), any()),
      ).thenAnswer((_) async => Result.success(expected));

      final result = await usecase.call('dave@test.com', 'StrongPwd9');

      expect(result.value, equals(expected));
    });
  });
}
