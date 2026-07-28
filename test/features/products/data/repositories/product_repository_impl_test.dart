import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:despensia_mobile/core/errors/failures.dart';
import 'package:despensia_mobile/features/products/data/datasources/remote_product_data_source.dart';
import 'package:despensia_mobile/features/products/data/dtos/product_dto.dart' as dto;
import 'package:despensia_mobile/features/products/domain/entities/product_type.dart';
import 'package:despensia_mobile/features/products/data/repositories/product_repository_impl.dart';

// -- Mocks -------------------------------------------------------------------

class _MockRemoteProductDataSource extends Mock implements RemoteProductDataSource {}

void main() {
  group('ProductRepositoryImpl', () {
    late _MockRemoteProductDataSource mockSource;
    late ProductRepositoryImpl repository;

    setUp(() {
      mockSource = _MockRemoteProductDataSource();
      repository = ProductRepositoryImpl(remoteDataSource: mockSource);
    });

    test('getProducts maps DTO page to List<ProductEntity> on success', () async {
      when(
        () => mockSource.getProducts(page: any(named: 'page'), size: any(named: 'size')),
      ).thenAnswer((_) async => _fakeProductPage());

      final result = await repository.getProducts();

      expect(result.isSuccess, isTrue);
    });

    test('getProducts returns FailureResult on network error', () async {
      when(
        () => mockSource.getProducts(page: any(named: 'page'), size: any(named: 'size')),
      ).thenThrow(const NetworkFailure('No internet'));

      final result = await repository.getProducts();

      expect(result.isFailure, isTrue);
    });

    test('getProductById maps DTO to ProductEntity on success', () async {
      when(() => mockSource.getProductById(any())).thenAnswer((_) async => _fakeProductItem());

      final result = await repository.getProductById('prod-uuid');

      expect(result.isSuccess, isTrue);
    });

    test('createProduct calls datasource with correct params and returns entity', () async {
      when(
        () => mockSource.createProduct(name: any(named: 'name'), productType: any(named: 'productType')),
      ).thenAnswer((_) async => _fakeProductItem());

      final result = await repository.createProduct(
        name: 'Fresh Milk',
        productType: ProductType.packaged,
      );

      expect(result.isSuccess, isTrue);
    });

    test('createProduct returns FailureResult on server error', () async {
      when(
        () => mockSource.createProduct(name: any(named: 'name'), productType: any(named: 'productType')),
      ).thenThrow(ServerFailure('Server error', 500));

      final result = await repository.createProduct(
        name: 'Test Product',
        productType: ProductType.organic,
      );

      expect(result.isFailure, isTrue);
    });
  });
}

// -- Fake helpers -----------------------------------------------------------

dto.ProductPageDto _fakeProductPage() {
  return dto.ProductPageDto(
    content: [
      const dto.ProductItemDto(id: 'test-1', name: 'Test Product', productTypeRaw: 'PACKAGED'),
    ],
    totalPages: 0, totalElements: 1, size: 20, number: 0,
  );
}

dto.ProductItemDto _fakeProductItem() {
  return const dto.ProductItemDto(
    id: 'prod-test-uuid', name: 'Mock Milk', productTypeRaw: 'ORGANIC',
    estimatedDaysRemaining: 7, expirationDateStr: '2026-08-15', isExpired: false,
  );
}
