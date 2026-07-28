import 'package:despensia_mobile/core/errors/failures.dart' show ValidationFailure;
import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_entity.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_type.dart';
import 'package:despensia_mobile/features/products/domain/repositories/product_repository.dart';

/// Use case for creating a new product.
class CreateProductUseCase {
  final ProductRepository repository;

  const CreateProductUseCase(this.repository);

  Future<Result<ProductEntity>> call({
    required String name,
    required ProductType productType,
  }) async {
    // Validate inputs before calling the repository (fail fast).
    if (name.trim().isEmpty) {
      return Result.failure(ValidationFailure('name', ['Product name is required']));
    }

    if (name.length < 2 || name.length > 100) {
      return Result.failure(ValidationFailure('name', [
        'Product name must be between 2 and 100 characters',
      ]));
    }

    return await repository.createProduct(name: name, productType: productType);
  }
}
