import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/inventory/domain/entities/inventory_item_entity.dart';
import 'package:despensia_mobile/features/inventory/domain/repositories/inventory_repository.dart';
import 'package:despensia_mobile/features/inventory/domain/usecases/add_inventory_item_usecase.dart';

class _MockInventoryRepository extends Mock implements InventoryRepository {}

void main() {
  group('AddInventoryItemUseCase', () {
    late AddInventoryItemUseCase useCase;
    late _MockInventoryRepository mockRepo;

    setUp(() {
      mockRepo = _MockInventoryRepository();
      useCase = AddInventoryItemUseCase(mockRepo);
    });

    test('returns success when repository call succeeds', () async {
      final fakeEntity = InventoryItemEntity(
        id: 'item-uuid',
        productId: null,
        name: 'Leche',
        quantity: 3,
        unit: 'litros',
        location: '',
      );

      when(() => mockRepo.addItem(
            productId: any(named: 'productId'),
            name: any(named: 'name'),
            quantity: any(named: 'quantity'),
            unit: any(named: 'unit'),
          )).thenAnswer((_) async => Result.success(fakeEntity));

      final result = await useCase(
        productId: '',
        name: 'Leche',
        quantity: 3,
        unit: 'litros',
      );

      expect(result.isSuccess, isTrue);
    });

    test('returns validation failure when name is empty', () async {
      final result = await useCase(
        productId: '',
        name: '   ',
        quantity: 3,
        unit: 'litros',
      );

      expect(result.isFailure, isTrue);
    });

    test('returns validation failure when quantity <= 0', () async {
      final result = await useCase(
        productId: '',
        name: 'Leche',
        quantity: 0,
        unit: 'litros',
      );

      expect(result.isFailure, isTrue);
    });

    test('trims whitespace from name before calling repository', () async {
      final fakeEntity = InventoryItemEntity(
        id: 'item-uuid',
        productId: null,
        name: 'Leche',
        quantity: 3,
        unit: 'litros',
        location: '',
      );

      when(() => mockRepo.addItem(
            productId: any(named: 'productId'),
            name: any(named: 'name'),
            quantity: any(named: 'quantity'),
            unit: any(named: 'unit'),
          )).thenAnswer((_) async => Result.success(fakeEntity));

      await useCase(
        productId: '',
        name: '  Leche  ',
        quantity: 3,
        unit: 'litros',
      );

      verify(() => mockRepo.addItem(
            productId: any(named: 'productId'),
            name: 'Leche', // trimmed
            quantity: 3,
            unit: 'litros',
          )).called(1);
    });
  });
}
