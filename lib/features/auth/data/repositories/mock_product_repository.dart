import 'package:despensia_mobile/core/errors/failures.dart';
import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_entity.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_type.dart';
import 'package:despensia_mobile/features/products/domain/repositories/product_repository.dart';

/// Mock implementation for local development.
///
/// Simulates product data without calling the backend API. Used when
/// [AppConfig.useMockAuth] is true so that presentation-layer screens can be
/// developed and tested independently of a running server.
class MockProductRepository implements ProductRepository {
  /// Synthetic products used to populate mock screens.
  static const _mockProducts = <ProductEntity>[
    ProductEntity(id: '1', name: 'Leche Entera', productType: ProductType.organic, estimatedDaysRemaining: 3),
    ProductEntity(id: '2', name: 'Pan Integral', productType: ProductType.packaged, estimatedDaysRemaining: 7),
    ProductEntity(id: '3', name: 'Yogurt Natural', productType: ProductType.organic, estimatedDaysRemaining: -1),
    ProductEntity(id: '4', name: 'Aceite de Oliva', productType: ProductType.packaged, estimatedDaysRemaining: 90),
    ProductEntity(id: '5', name: 'Queso Manchego', productType: ProductType.organic, estimatedDaysRemaining: 14),
    ProductEntity(id: '6', name: 'Mantequilla', productType: ProductType.packaged, estimatedDaysRemaining: 2),
    ProductEntity(id: '7', name: 'Jugo de Naranja', productType: ProductType.organic, estimatedDaysRemaining: 5),
    ProductEntity(id: '8', name: 'Arroz Integral', productType: ProductType.packaged, estimatedDaysRemaining: 120),
    ProductEntity(id: '9', name: 'Pasta Spaghetti', productType: ProductType.packaged, estimatedDaysRemaining: 60),
    ProductEntity(id: '10', name: 'Atún en Lata', productType: ProductType.packaged, estimatedDaysRemaining: 365),
    ProductEntity(id: '11', name: 'Tomate San Marzano', productType: ProductType.organic, estimatedDaysRemaining: 4),
    ProductEntity(id: '12', name: 'Ajo Negro', productType: ProductType.organic, estimatedDaysRemaining: -5),
    ProductEntity(id: '13', name: 'Chocolate Amargo 80%', productType: ProductType.packaged, estimatedDaysRemaining: 45),
    ProductEntity(id: '14', name: 'Almendras Tostadas', productType: ProductType.organic, estimatedDaysRemaining: 20),
    ProductEntity(id: '15', name: 'Avena en Hojuelas', productType: ProductType.packaged, estimatedDaysRemaining: 30),
    ProductEntity(id: '16', name: 'Limones Frescos', productType: ProductType.organic, estimatedDaysRemaining: 1),
    ProductEntity(id: '17', name: 'Huevos de Campo', productType: ProductType.organic, estimatedDaysRemaining: 6),
    ProductEntity(id: '18', name: 'Café Molido', productType: ProductType.packaged, estimatedDaysRemaining: 200),
    ProductEntity(id: '19', name: 'Fresas Orgánicas', productType: ProductType.organic, estimatedDaysRemaining: -2),
    ProductEntity(id: '20', name: 'Pechuga de Pollo', productType: ProductType.packaged, estimatedDaysRemaining: 3),
    // Extra items for pagination testing.
    ProductEntity(id: '21', name: 'Leche Deslactosada', productType: ProductType.organic, estimatedDaysRemaining: 8),
    ProductEntity(id: '22', name: 'Galletas Integrales', productType: ProductType.packaged, estimatedDaysRemaining: 40),
  ];

  @override
  Future<Result<List<ProductEntity>>> getProducts({int page = 0, int size = 20, String? sort}) async {
    // Simulate network delay.
    await Future.delayed(const Duration(milliseconds: 300));

    final start = page * size;
    if (start >= _mockProducts.length) return Result.success(<ProductEntity>[]);

    final end = (start + size).clamp(0, _mockProducts.length);
    final items = _mockProducts.sublist(start, end);
    // Sort by name ascending if requested.
    if (sort == 'name') {
      items.sort((a, b) => a.name.compareTo(b.name));
    }

    return Result.success(items);
  }

  @override
  Future<Result<ProductEntity>> getProductById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final product = _mockProducts.firstWhere((p) => p.id == id, orElse: () => throw const NotFoundException('Product not found'));
      return Result.success(product);
    } catch (_) {
      return Result.failure(const NotFoundException('Product not found'));
    }
  }

  @override
  Future<Result<ProductEntity>> createProduct({required String name, required ProductType productType}) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final newId = '${_mockProducts.length + 1}';
    return Result.success(
      ProductEntity(id: newId, name: name, productType: productType),
    );
  }
}
