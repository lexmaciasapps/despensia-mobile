import 'package:flutter_test/flutter_test.dart';
import 'package:despensia_mobile/core/errors/failures.dart';
import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_entity.dart' show ProductEntity;
import 'package:despensia_mobile/features/products/domain/entities/product_type.dart';
import 'package:despensia_mobile/features/products/domain/repositories/product_repository.dart';
import 'package:despensia_mobile/features/products/domain/usecases/create_product_usecase.dart';

void main() {
  group('CreateProductUseCase', () {
    test('validation fails when name is empty string', () async {
      final useCase = CreateProductUseCase(_FakeRepo());
      
      final result = await useCase.call(name: '', productType: ProductType.packaged);
      
      expect(result.isFailure, isTrue);
    });

    test('validation fails when name is too short (1 char)', () async {
      final useCase = CreateProductUseCase(_FakeRepo());
      
      final result = await useCase.call(name: 'A', productType: ProductType.organic);
      
      expect(result.isFailure, isTrue);
    });

    test('validation passes for valid name and calls repository with correct params', () async {
      final fakeRepo = _CapturingRepo();
      final useCase = CreateProductUseCase(fakeRepo);

      final result = await useCase.call(name: 'Fresh Milk', productType: ProductType.packaged);

      expect(result.isSuccess, isTrue);
      expect(fakeRepo.lastName, equals('Fresh Milk'));
      expect(fakeRepo.lastProductType, equals(ProductType.packaged));
    });
  });
}

// -- Fake repository (no mocktail needed) ------------------------------------

class _FakeRepo implements ProductRepository {
  @override Future<Result<List<ProductEntity>>> getProducts({int page = 0, int size = 20, String? sort}) async => Result.success([]);
  
  @override Future<Result<ProductEntity>> getProductById(String id) async => Result.failure(_testNetworkFailure);
  
  @override Future<Result<ProductEntity>> createProduct({required String name, required ProductType productType}) async {
    lastName = name;
    lastProductType = productType;
    return Result.success(const _FakeEntity());
  }

  String? lastName;
  ProductType? lastProductType;
}

class _CapturingRepo implements ProductRepository {
  @override Future<Result<List<ProductEntity>>> getProducts({int page = 0, int size = 20, String? sort}) async => Result.success([]);
  
   @override Future<Result<ProductEntity>> getProductById(String id) async => Result.failure(_testNetworkFailure);
   
   @override Future<Result<ProductEntity>> createProduct({required String name, required ProductType productType}) async {
     lastName = name;
     lastProductType = productType;
     return Result.success(const _FakeEntity());
   }

   String? lastName;
   ProductType? lastProductType;
}

// NetworkFailure has a default constructor — use it directly as the failure type.
const _testNetworkFailure = NetworkFailure('not implemented');

/// Minimal stub for Result<ProductEntity> in tests.
class _FakeEntity implements ProductEntity {
  const _FakeEntity();
  
  @override final String id = 'fake';
  @override final String name = 'Fake';
  @override final ProductType productType = ProductType.packaged;
  @override final int? estimatedDaysRemaining = null;
  @override final DateTime? expirationDate = null;
  @override final bool? isExpired = false;

  @override bool get hasExpiration => false;
  @override String get productTypeDisplay => 'Fake';
  @override String get expirationDisplay => '';

  @override ProductEntity copyWith({String? id, String? name, ProductType? productType, int? estimatedDaysRemaining, DateTime? expirationDate, bool? isExpired}) {
    return this;
  }

  @override bool operator ==(Object other) => identical(this, other);
  @override int get hashCode => 'fake'.hashCode;
}
