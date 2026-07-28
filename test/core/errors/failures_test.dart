import 'package:flutter_test/flutter_test.dart';
import 'package:despensia_mobile/core/errors/failures.dart';

void main() {
  group('Failure', () {
    test('NetworkFailure has correct message', () {
      const failure = NetworkFailure();
      expect(failure.message, 'Network error occurred');

      const customMessage = 'Connection refused';
      // ignore: prefer_const_constructors — runtime message test
      final customFailure = NetworkFailure(customMessage);
      expect(customFailure.message, customMessage);
    });

    test('ServerFailure stores statusCode and delegates to super.message', () {
      const failure = ServerFailure('Internal server error', 500);
      expect(failure.message, 'Internal server error');
      expect(failure.statusCode, 500);
      expect(failure.toString(), contains('500'));
    });

    test('ValidationFailure has field and messages properties', () {
      // ignore: prefer_const_constructors — messages list is not a compile-time constant literal suitable for const
      final failure = ValidationFailure(
        'email',
        <String>['required', 'invalid format'],
      );
      expect(failure.field, 'email');
      expect(failure.messages, ['required', 'invalid format']);
      expect(
        failure.toString(),
        contains('Validation failed on "email"'),
      );
    });

    test('AppFailure creates instance correctly', () {
      const failure = AppFailure('Something went wrong');
      expect(failure.message, 'Something went wrong');
      expect(failure.toString(), startsWith('Failure:'));
    });
  });
}
