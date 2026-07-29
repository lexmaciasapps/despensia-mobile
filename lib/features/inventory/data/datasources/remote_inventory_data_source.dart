import 'package:dio/dio.dart';
import 'package:despensia_mobile/config/app_config.dart';
import 'package:despensia_mobile/core/errors/failures.dart';
import 'package:despensia_mobile/features/inventory/data/dtos/inventory_item_dto.dart' as dto;

/// Remote data source for inventory API calls.
class RemoteInventoryDataSource {
  RemoteInventoryDataSource({required Dio dio}) : _dio = dio;

  final Dio _dio;

  /// Fetch paginated inventory items: GET /api/inventory/items?page=&size=
  Future<dto.InventoryItemPageDto> getItems({
    int page = 0,
    int size = 20,
    String? sort,
  }) async {
    try {
      final response = await _dio.get(
        '${AppConfig.apiUrl}/inventory/items',
        queryParameters: {
          'page': page,
          'size': size,
          if (sort != null) 'sort': sort,
        },
      );

      return dto.InventoryItemPageDto.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw _mapDioError(e);
    }
  }

  /// Fetch a single inventory item: GET /api/inventory/items/{id}
  Future<dto.InventoryItemDto> getItemById(String id) async {
    try {
      final response = await _dio.get('${AppConfig.apiUrl}/inventory/items/$id');
      return dto.InventoryItemDto.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw _mapDioError(e);
    }
  }

  /// Add an item to inventory: POST /api/inventory/items
  Future<dto.InventoryItemDto> addItem({
    required String productId,
    required String name,
    required int quantity,
    required String unit,
  }) async {
    try {
      final response = await _dio.post(
        '${AppConfig.apiUrl}/inventory/items',
        data: {
          'productId': productId,
          'name': name.trim(),
          'quantity': quantity,
          'unit': unit,
        },
      );

      return dto.InventoryItemDto.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw _mapDioError(e);
    }
  }

  /// Update item quantity: PUT /api/inventory/items/{id}/quantity
  Future<dto.InventoryItemDto> updateQuantity(String id, int quantity) async {
    try {
      final response = await _dio.put(
        '${AppConfig.apiUrl}/inventory/items/$id/quantity',
        data: {'quantity': quantity},
      );

      return dto.InventoryItemDto.fromJson(response.data as Map<String, dynamic>);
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
          return ServerFailure('Inventory item not found', statusCode);
        }
        return ServerFailure(e.message ?? 'Bad response', statusCode);
    }
  }
}
