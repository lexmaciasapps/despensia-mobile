/// Base failure class for the core layer.
///
/// All failures in the app must extend [Failure] to provide a uniform
/// error-handling surface across repository and use-case boundaries.
sealed class Failure {
  const Failure(this.message);

  final String message;

  @override
  String toString() => 'Failure: $message';
}

/// Network-related failures (no connectivity, timeout, DNS).
final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Network error occurred']);
}

/// Server-side failures carrying an HTTP status code.
final class ServerFailure extends Failure {
  const ServerFailure(super.message, this.statusCode);

  final int statusCode;

  @override
  String toString() => 'ServerFailure: $message (code: $statusCode)';
}

/// Validation failure with field-level detail.
final class ValidationFailure extends Failure {
  const ValidationFailure(this.field, this.messages) : super('Validation failed on "$field"');

  final String field;
  final List<String> messages;

  @override
  String toString() => 'ValidationFailure: $message (fields: ${messages.join(", ")})';
}

/// Generic application failures (unexpected errors).
final class AppFailure extends Failure {
  const AppFailure(super.message);
}
