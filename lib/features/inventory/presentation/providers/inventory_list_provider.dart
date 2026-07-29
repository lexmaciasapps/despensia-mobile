import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/inventory/domain/entities/inventory_item_entity.dart';
import 'package:despensia_mobile/features/inventory/domain/repositories/inventory_repository.dart';

/// Provider that exposes the [InventoryRepository] instance.
final inventoryRepositoryProvider = Provider<InventoryRepository>((ref) {
  // TODO: wire with getIt or riverpod_gen after DI setup is complete.
  throw UnimplementedError('inventoryRepositoryProvider not yet wired');
});

/// AsyncNotifier that manages the inventory list state.
class InventoryListNotifier extends AsyncNotifier<List<InventoryItemEntity>> {
  @override
  Future<List<InventoryItemEntity>> build() async {
    _repository = ref.read(inventoryRepositoryProvider);
    await fetchItems();
    return state.valueOrNull ?? [];
  }

  late final InventoryRepository _repository;

  /// Fetch the first page of inventory items.
  Future<void> fetchItems({int page = 0, int size = 20}) async {
    state = const AsyncValue.loading();
    try {
      final result = await _repository.getItems(page: page, size: size);
      if (result is Success<List<InventoryItemEntity>>) {
        state = AsyncValue.data(result.value!);
      } else {
        // FailureResult case — use a generic error message.
        state = AsyncValue.error('Failed to load inventory', StackTrace.current);
      }
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  /// Update the quantity of an item and refresh the list.
  Future<void> updateQuantity(String itemId, int newQuantity) async {
    final previous = state.valueOrNull ?? [];
    state = AsyncValue.data(previous);

    try {
      final result = await _repository.updateQuantity(itemId, newQuantity);
      if (result is Success<InventoryItemEntity>) {
        // Refresh the full list to keep in sync with backend.
        await fetchItems();
      } else {
        state = AsyncValue.error('Failed to update quantity', StackTrace.current);
      }
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }
}

/// Provider for the inventory list.
final inventoryListProvider = AsyncNotifierProvider<InventoryListNotifier, List<InventoryItemEntity>>(() => InventoryListNotifier());
