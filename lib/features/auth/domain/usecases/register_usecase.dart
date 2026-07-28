import 'package:despensia_mobile/core/errors/failures.dart';
import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/core/utils/validators.dart';
import 'package:despensia_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:despensia_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Use case that validates and delegates registration to [AuthRepository].
class RegisterUseCase {
  final AuthRepository repository;

  const RegisterUseCase(this.repository);

  Future<Result<UserEntity>> call(String email, String password) async {
    // Validate inputs first (fail fast before calling repo).
    final emailError = Validator.emailValidator(email);
    if (emailError != null) {
      return Result.failure(ValidationFailure('email', [emailError]));
    }

    final passError = Validator.passwordStrengthValidator(password);
    if (passError != null) {
      return Result.failure(ValidationFailure('password', [passError]));
    }

    // Delegate to repository — domain logic doesn't care about transport.
    return await repository.register(email, password);
  }
}
