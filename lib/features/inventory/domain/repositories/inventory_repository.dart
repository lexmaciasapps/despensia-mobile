import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/inventory/domain/entities/inventory_item_entity.dart';

/// Repository contract for inventory operations.
abstract class InventoryRepository {
  /// Fetch paginated list of inventory items.
  Future<Result<List<InventoryItemEntity>>> getItems({
    int page = 0,
    int size = 20,
    String? sort,
  });

  /// Get a single inventory item by ID.
  Future<Result<InventoryItemEntity>> getItemById(String id);

  /// Add an item to the inventory.
  Future<Result<InventoryItemEntity>> addItem({
    required String productId,
    required String name,
    required int quantity,
    required String unit,
  });

  /// Update the quantity of an existing inventory item.
  Future<Result<InventoryItemEntity>> updateQuantity(String id, int quantity);
}
