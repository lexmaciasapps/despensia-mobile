// ignore_for_file: depend_on_referenced_packages — riverpod is transitively available via flutter_riverpod.

import 'dart:async' show FutureOr;

import 'package:riverpod/riverpod.dart';
import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:despensia_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Authentication status flow.
enum AuthStatus { unknown, unauthenticated, loading, authenticated }

/// Immutable auth state carried by [AuthStateNotifier].
class AuthState {
  final AuthStatus status;
  final String? userId;
  final String? name;
  final Failure? error;

  const AuthState({
    this.status = AuthStatus.unknown,
    this.userId,
    this.name,
    this.error,
  });

  factory AuthState.initial() => const AuthState(status: AuthStatus.unauthenticated);

  AuthState copyWith({
    AuthStatus? status,
    String? userId,
    String? name,
    Failure? error,
  }) {
    return AuthState(
      status: status ?? this.status,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      error: error ?? this.error,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuthState && status == other.status && userId == other.userId && name == other.name;

  @override
  int get hashCode => Object.hash(status, userId, name);
}

/// Provides the current authentication state and login/register/logout actions.
class AuthStateNotifier extends AutoDisposeAsyncNotifier<AuthState> {
  @override
  FutureOr<AuthState> build() {
    // Guest mode by default — token is nullable/deferred on backend.
    return AuthState.initial();
  }

  /// Attempt to log in with [email] and [password].
  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();

    final repository = ref.read(authRepositoryProvider);
    try {
      final result = await repository.login(email, password);
      if (result is Success<UserEntity>) {
        // ignore: avoid_non_null_assertion — value is always non-null in the Success case.
        state = AsyncValue.data(
          AuthState(
            status: AuthStatus.authenticated,
            userId: result.value!.userId,
            name: result.value!.name,
          ),
        );
      } else {
        final failure = (result as FailureResult<UserEntity>).error;
        state = AsyncValue.data(
          AuthState(status: AuthStatus.unauthenticated, error: failure),
        );
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// Attempt to register a new account with [email] and [password].
  Future<void> register(String email, String password) async {
    state = const AsyncValue.loading();

    final repository = ref.read(authRepositoryProvider);
    try {
      final result = await repository.register(email, password);
      if (result is Success<UserEntity>) {
        // ignore: avoid_non_null_assertion — value is always non-null in the Success case.
        state = AsyncValue.data(
          AuthState(
            status: AuthStatus.authenticated,
            userId: result.value!.userId,
            name: result.value!.name,
          ),
        );
      } else {
        final failure = (result as FailureResult<UserEntity>).error;
        state = AsyncValue.data(
          AuthState(status: AuthStatus.unauthenticated, error: failure),
        );
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  /// Clear authentication state (logout).
  void logout() => state = AsyncValue.data(AuthState.initial());
}

// -- Provider wiring ---------------------------------------------------------

/// Repository binding — in production this would come from a `flutter_riverpod`
/// `ProviderContainer` setup; for now we resolve it inline.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  // Placeholder: will be wired by the DI layer (Slice 3).
  throw UnimplementedError('authRepositoryProvider not yet bound');
});

/// The authentication state notifier provider.
final authStateNotifierProvider = AsyncNotifierProvider.autoDispose<AuthStateNotifier, AuthState>(
  () => AuthStateNotifier(),
);
