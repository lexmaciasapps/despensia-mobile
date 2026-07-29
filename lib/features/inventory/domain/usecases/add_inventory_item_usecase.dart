import 'package:despensia_mobile/core/errors/failures.dart' show ValidationFailure;
import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/inventory/domain/entities/inventory_item_entity.dart';
import 'package:despensia_mobile/features/inventory/domain/repositories/inventory_repository.dart';

/// Use case for adding a new inventory item.
class AddInventoryItemUseCase {
  final InventoryRepository repository;

  const AddInventoryItemUseCase(this.repository);

  Future<Result<InventoryItemEntity>> call({
    required String productId,
    required String name,
    required int quantity,
    required String unit,
  }) async {
    if (name.trim().isEmpty) {
      return Result.failure(ValidationFailure('name', ['Name is required']));
    }

    if (quantity <= 0) {
      return Result.failure(ValidationFailure('quantity', [
        'Quantity must be greater than zero',
      ]));
    }

    return await repository.addItem(
      productId: productId,
      name: name.trim(),
      quantity: quantity,
      unit: unit,
    );
  }
}
