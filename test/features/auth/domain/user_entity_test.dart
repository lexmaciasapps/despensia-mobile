// Task T10: Tests for UserEntity — written BEFORE implementation (RED phase).
import 'package:flutter_test/flutter_test.dart';
import 'package:despensia_mobile/features/auth/domain/entities/user_entity.dart';

void main() {
  group('UserEntity', () {
    // --- Construction ---

    test('can be constructed with valid userId and name', () {
      const entity = UserEntity(userId: '123', name: 'Alice');
      expect(entity.userId, equals('123'));
      expect(entity.name, equals('Alice'));
    });

    // --- isNotEmpty ---

    test('isNotEmpty returns true when both fields are non-empty', () {
      const entity = UserEntity(userId: 'abc', name: 'Bob');
      expect(entity.isNotEmpty, isTrue);
    });

    test('isNotEmpty returns false when userId is empty', () {
      const entity = UserEntity(userId: '', name: 'Bob');
      expect(entity.isNotEmpty, isFalse);
    });

    test('isNotEmpty returns false when name is empty', () {
      const entity = UserEntity(userId: 'abc', name: '');
      expect(entity.isNotEmpty, isFalse);
    });

    // --- Equality ---

    group('equality operator ==', () {
      test('two entities with same values are equal', () {
        const a = UserEntity(userId: 'u1', name: 'Carol');
        const b = UserEntity(userId: 'u1', name: 'Carol');
        expect(a, equals(b));
      });

      test('entities with different userIds are not equal', () {
        const a = UserEntity(userId: 'u1', name: 'Carol');
        const b = UserEntity(userId: 'u2', name: 'Carol');
        expect(a, isNot(equals(b)));
      });

      test('entities with different names are not equal', () {
        const a = UserEntity(userId: 'u1', name: 'Carol');
        const b = UserEntity(userId: 'u1', name: 'Dave');
        expect(a, isNot(equals(b)));
      });

      test('entity is not equal to null', () {
        const entity = UserEntity(userId: 'u1', name: 'Eve');
        expect(entity, isNot(equals(null)));
      });

      test('entity is not equal to a different type', () {
        const entity = UserEntity(userId: 'u1', name: 'Eve');
        expect(entity, isNot(equals('not an entity')));
      });
    });

    // --- hashCode consistency with equality ---

    group('hashCode consistency', () {
      test('equal entities have equal hashCodes', () {
        const a = UserEntity(userId: 'u1', name: 'Frank');
        const b = UserEntity(userId: 'u1', name: 'Frank');
        expect(a.hashCode, equals(b.hashCode));
      });

      test('different userId produces different hashCode (statistically)', () {
        final entityA = UserEntity(userId: 'aaa', name: 'Grace');
        final entityB = UserEntity(userId: 'zzz', name: 'Grace');
        expect(entityA.hashCode, isNot(equals(entityB.hashCode)));
      });

      test('different name produces different hashCode (statistically)', () {
        final entityA = UserEntity(userId: 'u1', name: 'Hank');
        final entityB = UserEntity(userId: 'u1', name: 'Ivy');
        expect(entityA.hashCode, isNot(equals(entityB.hashCode)));
      });
    });

    // --- identity (identical) ---

    test('identical references are equal', () {
      const entity = UserEntity(userId: 'x', name: 'Jack');
      expect(identical(entity, entity), isTrue);
      expect(entity == entity, isTrue);
    });
  });
}
