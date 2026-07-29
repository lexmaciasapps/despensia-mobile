import 'package:despensia_mobile/core/errors/failures.dart' show ValidationFailure;
import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/inventory/domain/entities/inventory_item_entity.dart';
import 'package:despensia_mobile/features/inventory/domain/repositories/inventory_repository.dart';

/// Use case for updating the quantity of an inventory item.
class UpdateQuantityUseCase {
  final InventoryRepository repository;

  const UpdateQuantityUseCase(this.repository);

  Future<Result<InventoryItemEntity>> call(String id, int newQuantity) async {
    if (newQuantity <= 0) {
      return Result.failure(ValidationFailure('quantity', [
        'Quantity must be greater than zero to update',
      ]));
    }

    return await repository.updateQuantity(id, newQuantity);
  }
}
