import 'package:despensia_mobile/core/result.dart';

// Re-exported for consumers.
export 'package:despensia_mobile/core/errors/failures.dart' show Failure;
import 'package:despensia_mobile/features/auth/domain/entities/user_entity.dart';

/// Repository contract for authentication operations.
abstract class AuthRepository {
  /// Attempt to log in with [email] and [password].
  Future<Result<UserEntity>> login(String email, String password);

  /// Attempt to register a new account with [email] and [password].
  Future<Result<UserEntity>> register(String email, String password);
}
