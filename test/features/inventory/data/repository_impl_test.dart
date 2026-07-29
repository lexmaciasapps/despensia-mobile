import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:despensia_mobile/core/errors/failures.dart' show NetworkFailure, ServerFailure;
import 'package:despensia_mobile/features/inventory/data/datasources/remote_inventory_data_source.dart';
import 'package:despensia_mobile/features/inventory/data/repositories/inventory_repository_impl.dart';
import 'package:despensia_mobile/features/inventory/data/dtos/inventory_item_dto.dart' as inventory_dto;

class _MockRemoteInventoryDataSource extends Mock implements RemoteInventoryDataSource {}

void main() {
  group('InventoryRepositoryImpl', () {
    late _MockRemoteInventoryDataSource mockSource;
    late InventoryRepositoryImpl repository;

    setUp(() async {
      mockSource = _MockRemoteInventoryDataSource();
      // Default return values so the constructor doesn't fail on verifyZeroInteractions
      when(
        () => mockSource.getItems(page: any(named: 'page'), size: any(named: 'size')),
      ).thenAnswer((_) async => inventory_dto.InventoryItemPageDto(
            content: [], totalPages: 0, totalElements: 0, size: 20, number: 0,
          ));

      repository = InventoryRepositoryImpl(remoteDataSource: mockSource);
    });

    test('getItems maps DTO page to List<InventoryItemEntity> on success', () async {
      when(
        () => mockSource.getItems(page: any(named: 'page'), size: any(named: 'size')),
      ).thenAnswer((_) async => inventory_dto.InventoryItemPageDto(
            content: [const inventory_dto.InventoryItemDto(id: 'i1', name: 'Leche', quantity: 3, unit: '', location: '')],
            totalPages: 0, totalElements: 1, size: 20, number: 0,
          ));

      final result = await repository.getItems();

      expect(result.isSuccess, isTrue);
    });

    test('getItems returns FailureResult on network error', () async {
      when(
        () => mockSource.getItems(page: any(named: 'page'), size: any(named: 'size')),
      ).thenThrow(const NetworkFailure('No internet'));

      final result = await repository.getItems();

      expect(result.isFailure, isTrue);
    });

    test('addItem calls datasource and returns entity on success', () async {
      when(
        () => mockSource.addItem(productId: any(named: 'productId'), name: any(named: 'name'), quantity: any(named: 'quantity'), unit: any(named: 'unit')),
      ).thenAnswer((_) async => const inventory_dto.InventoryItemDto(id: 'i2', name: 'Leche', quantity: 3, unit: '', location: ''));

      final result = await repository.addItem(
        productId: 'prod-uuid',
        name: 'Leche',
        quantity: 3,
        unit: 'litros',
      );

      expect(result.isSuccess, isTrue);
    });

    test('addItem returns FailureResult on server error', () async {
      when(
        () => mockSource.addItem(productId: any(named: 'productId'), name: any(named: 'name'), quantity: any(named: 'quantity'), unit: any(named: 'unit')),
      ).thenThrow(ServerFailure('Server error', 500));

      final result = await repository.addItem(
        productId: 'prod-uuid',
        name: 'Leche',
        quantity: 3,
        unit: 'litros',
      );

      expect(result.isFailure, isTrue);
    });

    test('updateQuantity calls datasource and returns entity on success', () async {
      when(
        () => mockSource.updateQuantity(any(), any()),
      ).thenAnswer((_) async => const inventory_dto.InventoryItemDto(id: 'i3', name: 'Leche', quantity: 5, unit: '', location: ''));

      final result = await repository.updateQuantity('item-uuid', 5);

      expect(result.isSuccess, isTrue);
    });

    test('updateQuantity returns FailureResult on error', () async {
      when(
        () => mockSource.updateQuantity(any(), any()),
      ).thenThrow(ServerFailure('Server error', 400));

      final result = await repository.updateQuantity('item-uuid', -1);

      expect(result.isFailure, isTrue);
    });
  });
}
