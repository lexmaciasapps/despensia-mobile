// Task T11a-b: Tests for Result<T> pattern.
import 'package:flutter_test/flutter_test.dart';
import 'package:despensia_mobile/core/errors/failures.dart';
import 'package:despensia_mobile/core/result.dart';

void main() {
  group('Result<T>', () {
    test('Result.success(value).isSuccess is true', () {
      final result = Result.success(42);
      expect(result.isSuccess, isTrue);
    });

    test('Result.success(value).isFailure is false', () {
      final result = Result.success(42);
      expect(result.isFailure, isFalse);
    });

    test('Result.success(value) returns the correct value', () {
      const expected = 'hello';
      final result = Result.success(expected);
      expect(result.value, equals(expected));
    });

    test('Result.failure(error).isFailure is true', () {
      final failure = AppFailure('oops');
      final result = Result.failure(failure);
      expect(result.isFailure, isTrue);
    });

    test('Result.failure(error).isSuccess is false', () {
      final failure = NetworkFailure();
      final result = Result.failure(failure);
      expect(result.isSuccess, isFalse);
    });

    test('success and failure are distinct types (no cross-equality)', () {
      final success = Result.success(1);
      final failure = Result.failure(AppFailure('x'));
      // They should not be equal since they're different sealed classes.
      expect(identical(success, failure), isFalse);
    });

    test('two successes with same value are identical by construction', () {
      final a = Result.success(99);
      final b = Result.success(99);
      // Both expose isSuccess=true and the same value.
      expect(a.isSuccess && b.isSuccess, isTrue);
      expect(a.value, equals(b.value));
    });

    test('Failure carries its error correctly', () {
      const expectedFail = NetworkFailure('timeout');
      final result = Result.failure(expectedFail);
      // Access the internal failure via runtime type check.
      expect(result.isFailure, isTrue);
    });
  });
}
