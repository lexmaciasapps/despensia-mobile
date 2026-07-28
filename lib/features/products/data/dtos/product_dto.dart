/// DTO for paginated product list response from backend.
class ProductPageDto {
  final List<ProductItemDto> content;
  final int totalPages;
  final int totalElements;
  final int size;
  final int number;

  const ProductPageDto({
    required this.content,
    required this.totalPages,
    required this.totalElements,
    required this.size,
    required this.number,
  });

  factory ProductPageDto.fromJson(Map<String, dynamic> json) {
    final contentJson = json['content'] as List<dynamic>?;
    
    return ProductPageDto(
      content: (contentJson ?? []).map((e) => ProductItemDto.fromJson(e as Map<String, dynamic>)).toList(),
      totalPages: (json['totalPages'] as int?) ?? 0,
      totalElements: (json['totalElements'] as int?) ?? 0,
      size: (json['size'] as int?) ?? 20,
      number: (json['number'] as int?) ?? 0,
    );
  }

  /// Convenience getter for whether there are more pages.
  bool get hasNext => number < totalPages - 1;
  
  /// Convenience getter for empty list check.
  bool get isEmptyList => content.isEmpty;
}

/// DTO for a single product item from backend [ProductItem] schema.
class ProductItemDto {
  final String id;
  final String name;
  final String productTypeRaw; // raw string from API: "PACKAGED" | "ORGANIC"
  final int? estimatedDaysRemaining;
  final String? expirationDateStr; // date-only format (e.g. "2026-08-15")
  final bool? isExpired;

  const ProductItemDto({
    required this.id,
    required this.name,
    required this.productTypeRaw,
    this.estimatedDaysRemaining,
    this.expirationDateStr,
    this.isExpired,
  });

  factory ProductItemDto.fromJson(Map<String, dynamic> json) {
    return ProductItemDto(
      id: (json['id'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      productTypeRaw: (json['productType'] as String?) ?? 'PACKAGED',
      estimatedDaysRemaining: json['estimatedDaysRemaining'] as int?,
      expirationDateStr: json['expirationDate'] as String?,
      isExpired: json['isExpired'] as bool?,
    );
  }

  /// Convert raw API string to domain ProductType enum.
  String get productType {
    switch (productTypeRaw.toUpperCase()) {
      case 'ORGANIC':
        return 'organic';
      default:
        return 'packaged';
    }
  }
}
