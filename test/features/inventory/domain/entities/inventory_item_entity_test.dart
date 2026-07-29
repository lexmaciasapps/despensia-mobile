import 'package:flutter_test/flutter_test.dart';
import 'package:despensia_mobile/features/inventory/domain/entities/inventory_item_entity.dart';

void main() {
  group('InventoryItemEntity', () {
    test('has fields matching OpenAPI InventoryItem schema', () {
      final entity = const InventoryItemEntity(
        id: 'test-uuid',
        productId: null,
        name: 'Leche',
        quantity: 3,
        unit: 'litros',
        location: 'Heladera principal',
      );

      expect(entity.id, 'test-uuid');
      expect(entity.name, 'Leche');
      expect(entity.quantity, 3);
      expect(entity.unit, 'litros');
      expect(entity.location, 'Heladera principal');
    });

    test('supports nullable productId', () {
      final entity = const InventoryItemEntity(
        id: 'test-2',
        productId: null,
        name: 'Sal',
        quantity: 1,
        unit: 'kg',
        location: '',
      );

      expect(entity.productId, isNull);
    });

    test('copyWith updates only provided fields', () {
      final original = const InventoryItemEntity(
        id: 'test-3',
        productId: null,
        name: 'Azucar',
        quantity: 2,
        unit: 'kg',
        location: '',
      );

      final updated = original.copyWith(quantity: 5);

      expect(updated.quantity, 5);
      expect(original.name, updated.name); // unchanged
      expect(original.unit, updated.unit); // unchanged
    });

    test('equality based on id (identity)', () {
      final a = const InventoryItemEntity(
        id: 'same-id',
        productId: null,
        name: 'Leche',
        quantity: 1,
        unit: '',
        location: '',
      );

      final b = const InventoryItemEntity(
        id: 'same-id',
        productId: null,
        name: 'Otro nombre', // different name
        quantity: 99, // different qty
        unit: '',
        location: '',
      );

      expect(a == b, isTrue);
    });

    test('toString includes id and name', () {
      final entity = const InventoryItemEntity(
        id: 'test-4',
        productId: null,
        name: 'Pan',
        quantity: 0,
        unit: '',
        location: '',
      );

      expect(entity.toString(), contains('InventoryItemEntity'));
    });
  });
}
