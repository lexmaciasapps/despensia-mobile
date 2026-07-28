// ignore_for_file: dangling_library_doc_comments
/// Exception classes used at the repository boundary.
///
/// Exceptions are thrown by repositories and caught / mapped to [Failure]s
/// in the use-case layer, keeping domain logic free of Flutter/Dio concerns.

/// Thrown when an HTTP request fails with a non-2xx response.
class ServerException implements Exception {
  const ServerException(this.message, this.statusCode);

  final String message;
  final int statusCode;

  @override
  String toString() => 'ServerException: $message (code: $statusCode)';
}

/// Thrown when network connectivity is unavailable.
class NetworkException implements Exception {
  const NetworkException([this.message = 'Network error occurred']);

  final String message;

  @override
  String toString() => 'NetworkException: $message';
}

/// Thrown when validation rules are violated.
class ValidationError implements Exception {
  const ValidationError(this.fields);

  final Map<String, List<String>> fields;

  @override
  String toString() =>
      'ValidationError: ${fields.entries.map((e) => '"${e.key}": ${e.value.join(", ")}').join("; ")}';
}

/// Generic application exception for unexpected errors.
class AppException implements Exception {
  const AppException([this.message = 'An unexpected error occurred']);

  final String message;

  @override
  String toString() => 'AppException: $message';
}
