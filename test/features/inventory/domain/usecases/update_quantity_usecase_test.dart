import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/inventory/domain/entities/inventory_item_entity.dart';
import 'package:despensia_mobile/features/inventory/domain/repositories/inventory_repository.dart';
import 'package:despensia_mobile/features/inventory/domain/usecases/update_quantity_usecase.dart';

class _MockInventoryRepository extends Mock implements InventoryRepository {}

void main() {
  group('UpdateQuantityUseCase', () {
    late UpdateQuantityUseCase useCase;
    late _MockInventoryRepository mockRepo;

    setUp(() {
      mockRepo = _MockInventoryRepository();
      useCase = UpdateQuantityUseCase(mockRepo);
    });

    test('returns success when repository call succeeds', () async {
      final fakeEntity = InventoryItemEntity(
        id: 'item-uuid',
        productId: null,
        name: 'Leche',
        quantity: 5,
        unit: 'litros',
        location: '',
      );

      when(() => mockRepo.updateQuantity(any(), any())).thenAnswer((_) async => Result.success(fakeEntity));

      final result = await useCase('item-uuid', 5);

      expect(result.isSuccess, isTrue);
    });

    test('returns validation failure when quantity <= 0', () async {
      final result = await useCase('item-uuid', -1);

      expect(result.isFailure, isTrue);
    });

    test('passes id and newQuantity to repository correctly', () async {
      final fakeEntity = InventoryItemEntity(
        id: 'item-uuid',
        productId: null,
        name: 'Leche',
        quantity: 10,
        unit: 'litros',
        location: '',
      );

      when(() => mockRepo.updateQuantity(any(), any())).thenAnswer((_) async => Result.success(fakeEntity));

      await useCase('item-uuid', 10);

      verify(() => mockRepo.updateQuantity('item-uuid', 10)).called(1);
    });
  });
}
