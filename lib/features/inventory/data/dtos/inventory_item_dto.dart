import 'package:despensia_mobile/features/inventory/domain/entities/inventory_item_entity.dart';

/// DTO for paginated inventory items response from backend.
class InventoryItemPageDto {
  final List<InventoryItemDto> content;
  final int totalPages;
  final int totalElements;
  final int size;
  final int number;

  const InventoryItemPageDto({
    required this.content,
    required this.totalPages,
    required this.totalElements,
    required this.size,
    required this.number,
  });

  factory InventoryItemPageDto.fromJson(Map<String, dynamic> json) {
    final contentJson = json['content'] as List<dynamic>?;

    return InventoryItemPageDto(
      content: (contentJson ?? []).map((e) => InventoryItemDto.fromJson(e as Map<String, dynamic>)).toList(),
      totalPages: (json['totalPages'] as int?) ?? 0,
      totalElements: (json['totalElements'] as int?) ?? 0,
      size: (json['size'] as int?) ?? 20,
      number: (json['number'] as int?) ?? 0,
    );
  }

  bool get hasNext => number < totalPages - 1;
}

/// DTO for a single inventory item from backend [InventoryItem] schema.
class InventoryItemDto {
  final String id;
  final String? productId;
  final String name;
  final int quantity;
  final String unit;
  final String location;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const InventoryItemDto({
    required this.id,
    this.productId,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.location,
    this.createdAt,
    this.updatedAt,
  });

  factory InventoryItemDto.fromJson(Map<String, dynamic> json) {
    return InventoryItemDto(
      id: (json['id'] as String?) ?? '',
      productId: json['productId'] as String?,
      name: (json['name'] as String?) ?? '',
      quantity: (json['quantity'] as int?) ?? 0,
      unit: (json['unit'] as String?) ?? '',
      location: (json['location'] as String?) ?? '',
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt'] as String) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt'] as String) : null,
    );
  }

  /// Convert DTO to domain entity.
  InventoryItemEntity toEntity() {
    return InventoryItemEntity(
      id: id,
      productId: productId,
      name: name,
      quantity: quantity,
      unit: unit,
      location: location,
    );
  }
}
