import 'package:flutter_test/flutter_test.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_entity.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_type.dart';

void main() {
  group('ProductEntity', () {
    test('can be constructed with all fields', () {
      final entity = ProductEntity(
        id: 'test-id-123',
        name: 'Organic Milk',
        productType: ProductType.organic,
        estimatedDaysRemaining: 5,
        expirationDate: DateTime.now().add(const Duration(days: 5)),
        isExpired: false,
      );

      expect(entity.id, equals('test-id-123'));
      expect(entity.name, equals('Organic Milk'));
      expect(entity.productType, equals(ProductType.organic));
      expect(entity.estimatedDaysRemaining, equals(5));
      expect(entity.hasExpiration, isTrue);
    });

    test('hasExpiration returns false when expirationDate is null', () {
      final entity = ProductEntity(
        id: 'test-id-2',
        name: 'Flour',
        productType: ProductType.packaged,
      );

      expect(entity.hasExpiration, isFalse);
    });

    test('expirationDisplay shows "Expires today" for same-day expiration', () {
      final entity = ProductEntity(
        id: 'test-id-3',
        name: 'Yogurt',
        productType: ProductType.organic,
        expirationDate: DateTime.now(),
      );

      expect(entity.expirationDisplay, equals('Expires today'));
    });

    test('expirationDisplay shows "Expired X days ago" for past dates', () {
      final entity = ProductEntity(
        id: 'test-id-4',
        name: 'Old Cheese',
        productType: ProductType.packaged,
        expirationDate: DateTime.now().subtract(const Duration(days: 3)),
      );

      expect(entity.expirationDisplay, equals('Expired 3 days ago'));
    });

    test('expirationDisplay shows "Expires in X days" for future dates', () {
      final entity = ProductEntity(
        id: 'test-id-5',
        name: 'Fresh Bread',
        productType: ProductType.organic,
        expirationDate: DateTime.now().add(const Duration(days: 4)),
      );

      expect(entity.expirationDisplay, startsWith('Expires in'));
    });

    test('productTypeDisplay returns correct label for PACKAGED', () {
      final entity = const ProductEntity(
        id: 'test-id-6',
        name: 'Canned Beans',
        productType: ProductType.packaged,
      );

      expect(entity.productTypeDisplay, equals('Packaged'));
    });

    test('productTypeDisplay returns correct label for ORGANIC', () {
      final entity = const ProductEntity(
        id: 'test-id-7',
        name: 'Fresh Spinach',
        productType: ProductType.organic,
      );

      expect(entity.productTypeDisplay, equals('Organic'));
    });

    test('equality operator == two entities with same ID are equal', () {
      final a = const ProductEntity(id: 'same-id', name: 'A', productType: ProductType.packaged);
      final b = const ProductEntity(id: 'same-id', name: 'B', productType: ProductType.organic);

      expect(a == b, isTrue);
    });

    test('equality operator == entities with different IDs are not equal', () {
      final a = const ProductEntity(id: 'id-1', name: 'A', productType: ProductType.packaged);
      final b = const ProductEntity(id: 'id-2', name: 'B', productType: ProductType.organic);

      expect(a == b, isFalse);
    });

    test('copyWith creates new instance with updated fields', () {
      final original = const ProductEntity(
        id: 'test-id',
        name: 'Original Name',
        productType: ProductType.packaged,
      );

      final copy = original.copyWith(name: 'Updated Name');

      expect(copy.id, equals(original.id));
      expect(copy.name, equals('Updated Name'));
      expect(copy.productType, equals(ProductType.packaged));
    });

    test('copyWith with no args returns equivalent entity', () {
      final original = const ProductEntity(
        id: 'test-id',
        name: 'Original',
        productType: ProductType.organic,
      );

      final copy = original.copyWith();

      expect(copy == original, isTrue);
    });
  });
}
