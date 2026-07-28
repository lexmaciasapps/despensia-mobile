import 'package:dio/dio.dart';
import 'package:despensia_mobile/config/app_config.dart';
import 'package:despensia_mobile/core/errors/failures.dart';
import 'package:despensia_mobile/features/products/data/dtos/product_dto.dart';

/// Remote data source for product API calls.
class RemoteProductDataSource {
  RemoteProductDataSource({required Dio dio}) : _dio = dio;

  final Dio _dio;

  /// Fetch paginated products from GET /api/products?page=&size=&sort=
  Future<ProductPageDto> getProducts({
    int page = 0,
    int size = 20,
    String? sort,
  }) async {
    try {
      final response = await _dio.get(
        '${AppConfig.apiUrl}/products',
        queryParameters: {
          'page': page,
          'size': size,
          if (sort != null) 'sort': sort,
        },
      );

      return ProductPageDto.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw _mapDioError(e);
    }
  }

  /// Fetch a single product by ID: GET /api/products/{id}
  Future<ProductItemDto> getProductById(String id) async {
    try {
      final response = await _dio.get('${AppConfig.apiUrl}/products/$id');
      return ProductItemDto.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw _mapDioError(e);
    }
  }

  /// Create a product: POST /api/products?name=&productType=
  Future<ProductItemDto> createProduct({
    required String name,
    required String productType, // "PACKAGED" or "ORGANIC" — uppercase matches backend enum
  }) async {
    try {
      final response = await _dio.post(
        '${AppConfig.apiUrl}/products',
        queryParameters: {
          'name': name.trim(),
          'productType': productType.toUpperCase(),
        },
      );

      return ProductItemDto.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw _mapDioError(e);
    }
  }

  /// Convert a [DioException] into an application-level Failure.
  Failure _mapDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const NetworkFailure('Connection timeout');
      case DioExceptionType.unknown:
        return const NetworkFailure('Unknown network error');
      case DioExceptionType.connectionError:
        return const NetworkFailure('No internet connection');
      case DioExceptionType.badResponse:
      case DioExceptionType.badCertificate:
      case DioExceptionType.cancel:
        final statusCode = e.response?.statusCode ?? 0;
        if (statusCode == 404) {
          return ServerFailure('Product not found', statusCode);
        }
        return ServerFailure(e.message ?? 'Bad response', statusCode);
    }
  }
}
