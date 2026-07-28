import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_entity.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_type.dart';

/// Repository contract for product operations.
abstract class ProductRepository {
  /// Fetch paginated list of products.
  Future<Result<List<ProductEntity>>> getProducts({
    int page = 0,
    int size = 20,
    String? sort,
  });

  /// Get a single product by ID.
  Future<Result<ProductEntity>> getProductById(String id);

  /// Create a new product entry via the backend API.
  /// 
  /// The backend uses query params for creation (not body):
  /// POST /api/products?name=Leche&productType=ORGANIC
  Future<Result<ProductEntity>> createProduct({
    required String name,
    required ProductType productType,
  });
}
