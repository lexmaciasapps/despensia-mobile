import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_entity.dart';
import 'package:despensia_mobile/features/products/domain/repositories/product_repository.dart';

/// Use case for fetching paginated product list.
class GetProductsUseCase {
  final ProductRepository repository;

  const GetProductsUseCase(this.repository);

  Future<Result<List<ProductEntity>>> call({
    int page = 0,
    int size = 20,
    String? sort,
  }) async {
    return await repository.getProducts(page: page, size: size, sort: sort);
  }
}
