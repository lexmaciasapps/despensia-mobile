import 'package:despensia_mobile/core/errors/failures.dart';

/// A simple sealed-result type replacing dartz/Either for domain-layer use.
///
/// [Success] carries a value; [FailureResult] carries an application [Failure].
/// Use factory constructors to create instances and boolean getters to inspect
/// state.
sealed class Result<T> {
  const Result();

  bool get isSuccess => false;
  bool get isFailure => false;
  T? get value => null;

  /// Factory for a successful result carrying [value].
  factory Result.success(T value) = Success<T>;

  /// Factory for a failed result carrying [error].
  factory Result.failure(Failure error) = FailureResult<T>;
}

/// Internal implementation: the success case.
final class Success<T> extends Result<T> {
  const Success(this._value);

  final T _value;

  @override
  bool get isSuccess => true;

  @override
  T? get value => _value;
}

/// Internal implementation: the failure case.
final class FailureResult<T> extends Result<T> {
  const FailureResult(this.error);

  final Failure error;

  @override
  bool get isFailure => true;
}
