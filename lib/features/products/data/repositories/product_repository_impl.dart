import 'package:despensia_mobile/core/errors/failures.dart';
import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/products/data/datasources/remote_product_data_source.dart';
import 'package:despensia_mobile/features/products/data/dtos/product_dto.dart' show ProductItemDto;
import 'package:despensia_mobile/features/products/domain/entities/product_entity.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_type.dart';
import 'package:despensia_mobile/features/products/domain/repositories/product_repository.dart';

/// Data-layer implementation of the [ProductRepository] contract.
class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl({required RemoteProductDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final RemoteProductDataSource _remoteDataSource;

  @override
  Future<Result<List<ProductEntity>>> getProducts({
    int page = 0,
    int size = 20,
    String? sort,
  }) async {
    try {
      final dtoPage = await _remoteDataSource.getProducts(
        page: page,
        size: size,
        sort: sort,
      );

      // Map DTOs to domain entities.
      final products = dtoPage.content.map((e) => _dtoToEntity(e)).toList();
      
      return Result.success(List<ProductEntity>.from(products));
    } catch (e) {
      if (e is Failure) return Result.failure(e);
      return Result.failure(AppFailure('Failed to fetch products: $e'));
    }
  }

  @override
  Future<Result<ProductEntity>> getProductById(String id) async {
    try {
      final dto = await _remoteDataSource.getProductById(id);
      return Result.success(_dtoToEntity(dto));
    } catch (e) {
      if (e is Failure) return Result.failure(e);
      return Result.failure(AppFailure('Failed to fetch product: $e'));
    }
  }

  @override
  Future<Result<ProductEntity>> createProduct({
    required String name,
    required ProductType productType,
  }) async {
    try {
      final dto = await _remoteDataSource.createProduct(
        name: name,
        productType: productType.name.toUpperCase(), // "PACKAGED" | "ORGANIC"
      );

      return Result.success(_dtoToEntity(dto));
    } catch (e) {
      if (e is Failure) return Result.failure(e);
      return Result.failure(AppFailure('Failed to create product: $e'));
    }
  }

  /// Map a [ProductItemDto] to domain [ProductEntity].
  static ProductEntity _dtoToEntity(ProductItemDto dto) {
    DateTime? expirationDate;
    if (dto.expirationDateStr != null && dto.expirationDateStr!.isNotEmpty) {
      try {
        // Backend sends date-only format "YYYY-MM-DD"
        final parts = dto.expirationDateStr!.split('-');
        if (parts.length == 3) {
          expirationDate = DateTime(
            int.parse(parts[0]),
            int.parse(parts[1]),
            int.parse(parts[2]),
          );
        }
      } catch (_) { /* ignore parse errors */ }
    }

    return ProductEntity(
      id: dto.id,
      name: dto.name,
      productType: _parseProductType(dto.productType),
      estimatedDaysRemaining: dto.estimatedDaysRemaining,
      expirationDate: expirationDate,
      isExpired: dto.isExpired ?? false,
    );
  }

  /// Parse the raw product type string to domain enum.
  static ProductType _parseProductType(String type) {
    switch (type.toLowerCase()) {
      case 'organic':
        return ProductType.organic;
      default:
        return ProductType.packaged;
    }
  }
}
