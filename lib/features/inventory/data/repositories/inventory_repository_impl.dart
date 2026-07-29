import 'package:despensia_mobile/core/errors/failures.dart';
import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/inventory/data/datasources/remote_inventory_data_source.dart';
import 'package:despensia_mobile/features/inventory/domain/entities/inventory_item_entity.dart';
import 'package:despensia_mobile/features/inventory/domain/repositories/inventory_repository.dart';

/// Data-layer implementation of the [InventoryRepository] contract.
class InventoryRepositoryImpl implements InventoryRepository {
  InventoryRepositoryImpl({required RemoteInventoryDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final RemoteInventoryDataSource _remoteDataSource;

  @override
  Future<Result<List<InventoryItemEntity>>> getItems({
    int page = 0,
    int size = 20,
    String? sort,
  }) async {
    try {
      final dtoPage = await _remoteDataSource.getItems(
        page: page,
        size: size,
        sort: sort,
      );

      return Result.success(dtoPage.content.map((e) => e.toEntity()).toList());
    } catch (e) {
      if (e is Failure) return Result.failure(e);
      return Result.failure(AppFailure('Failed to fetch inventory items: $e'));
    }
  }

  @override
  Future<Result<InventoryItemEntity>> getItemById(String id) async {
    try {
      final dto = await _remoteDataSource.getItemById(id);
      return Result.success(dto.toEntity());
    } catch (e) {
      if (e is Failure) return Result.failure(e);
      return Result.failure(AppFailure('Failed to fetch inventory item: $e'));
    }
  }

  @override
  Future<Result<InventoryItemEntity>> addItem({
    required String productId,
    required String name,
    required int quantity,
    required String unit,
  }) async {
    try {
      final dto = await _remoteDataSource.addItem(
        productId: productId,
        name: name,
        quantity: quantity,
        unit: unit,
      );

      return Result.success(dto.toEntity());
    } catch (e) {
      if (e is Failure) return Result.failure(e);
      return Result.failure(AppFailure('Failed to add inventory item: $e'));
    }
  }

  @override
  Future<Result<InventoryItemEntity>> updateQuantity(String id, int quantity) async {
    try {
      final dto = await _remoteDataSource.updateQuantity(id, quantity);
      return Result.success(dto.toEntity());
    } catch (e) {
      if (e is Failure) return Result.failure(e);
      return Result.failure(AppFailure('Failed to update inventory item: $e'));
    }
  }
}
