// ignore_for_file: depend_on_referenced_packages — riverpod is transitively available via flutter_riverpod.

import 'dart:async' show FutureOr;

import 'package:despensia_mobile/config/app_config.dart';
import 'package:despensia_mobile/core/errors/failures.dart';
import 'package:despensia_mobile/core/result.dart';
import 'package:despensia_mobile/features/auth/data/repositories/mock_product_repository.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_entity.dart';
import 'package:despensia_mobile/features/products/domain/repositories/product_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// State for the product list screen.
enum ProductListStatus { initial, loading, loaded, error }

/// Immutable state carried by [ProductListNotifier].
class ProductListState {
  final List<ProductEntity> products;
  final int currentPage;
  final bool hasMorePages;
  final ProductListStatus status;
  final String? errorMessage;

  const ProductListState({
    this.products = const [],
    this.currentPage = -1,
    this.hasMorePages = true,
    this.status = ProductListStatus.initial,
    this.errorMessage,
  });

  ProductListState copyWith({
    List<ProductEntity>? products,
    int? currentPage,
    bool? hasMorePages,
    ProductListStatus? status,
    String? errorMessage,
  }) {
    return ProductListState(
      products: products ?? this.products,
      currentPage: currentPage ?? this.currentPage,
      hasMorePages: hasMorePages ?? this.hasMorePages,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductListState &&
          products == other.products &&
          currentPage == other.currentPage &&
          hasMorePages == other.hasMorePages &&
          status == other.status &&
          errorMessage == other.errorMessage;

  @override
  int get hashCode => Object.hash(products, currentPage, hasMorePages, status, errorMessage);
}

/// Riverpod AsyncNotifier that fetches paginated products from the repository.
class ProductListNotifier extends AutoDisposeAsyncNotifier<ProductListState> {
  /// The pageSize used for pagination requests.
  static const _pageSize = 20;

  @override
  FutureOr<ProductListState> build() async {
    // Initial load fires immediately on provider creation.
    final result = await _fetchProducts(0);
    return result;
  }

  /// Internal paginated fetch helper.
  Future<ProductListState> _fetchProducts(int page) async {
    // Use AsyncValue.loading to indicate loading state while preserving previous data.
    state = const AsyncLoading<ProductListState>().copyWithPrevious(state);

    final repository = ref.read(productRepositoryProvider);
    try {
      final result = await repository.getProducts(page: page, size: _pageSize);

      if (result is Success<List<ProductEntity>>) {
        final fetched = List<ProductEntity>.from(result.value!);
        // Determine hasMorePages from the list length — if we got fewer items than pageSize, there are no more pages.
        final hasMore = fetched.length >= _pageSize;

        return ProductListState(
          products: [...state.value?.products ?? [], ...fetched],
          currentPage: page,
          hasMorePages: hasMore,
          status: ProductListStatus.loaded,
        );
      } else {
        final failure = (result as FailureResult<List<ProductEntity>>).error;
        return state.value?.copyWith(
              errorMessage: _failureMessage(failure),
              status: ProductListStatus.error,
            ) ??
            const ProductListState(status: ProductListStatus.error);
      }
    } catch (e) {
      final msg = e.toString();
      final fallback = const ProductListState(errorMessage: 'Failed to load products', status: ProductListStatus.error);
      return state.value?.copyWith(
            errorMessage: msg,
            status: ProductListStatus.error,
          ) ??
          fallback;
    }
  }

  /// Refresh the product list from page zero.
  Future<void> refresh() async {
    final result = await _fetchProducts(0);
    state = AsyncValue.data(result);
  }

  /// Load the next page of products (infinite scroll).
  Future<void> loadMore() async {
    final data = state.value;
    if (data == null || !data.hasMorePages) return;

    final result = await _fetchProducts(data.currentPage + 1);
    state = AsyncValue.data(result);
  }

  /// Convert a [Failure] to a user-friendly message string.
  static String _failureMessage(Failure failure) {
    if (failure is NetworkFailure) return 'No internet connection';
    final serverFail = failure as dynamic;
    // ignore: avoid_dynamic_calls — checking for statusCode field on Failure subclasses
    if (serverFail.statusCode != null && serverFail.statusCode! >= 500) {
      return 'Server error, please try again later';
    }
    return failure.message;
  }
}

// -- Provider wiring ---------------------------------------------------------

/// Provides the [ProductRepository] implementation based on AppConfig.useMockAuth.
///
/// When `AppConfig.useMockAuth` is true (development mode), returns a mock that
/// simulates product data without calling the backend API.
final productRepositoryProvider = Provider<ProductRepository>((ref) {
  if (AppConfig.useMockAuth) {
    return MockProductRepository();
  }

  // TODO: Wire real repository with Dio + RemoteProductDataSource when Slice X is done.
  throw UnimplementedError('productRepositoryProvider not yet bound to production implementation');
});

/// The product list notifier provider.
final productListNotifierProvider = AsyncNotifierProvider.autoDispose<ProductListNotifier, ProductListState>(
  () => ProductListNotifier(),
);
