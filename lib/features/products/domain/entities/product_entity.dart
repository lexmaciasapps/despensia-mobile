import 'product_type.dart';

/// Domain entity representing a product in the Despensia catalog.
/// 
/// Mirrors the backend [ProductItem] schema from the OpenAPI spec:
/// - id (UUID)
/// - name
/// - productType (PACKAGED | ORGANIC)
/// - estimatedDaysRemaining — how many days until expiry
/// - expirationDate — nullable, date-only string from backend
/// - isExpired — computed flag from backend
class ProductEntity {
  final String id;
  final String name;
  final ProductType productType;
  final int? estimatedDaysRemaining;
  final DateTime? expirationDate;
  final bool? isExpired;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.productType,
    this.estimatedDaysRemaining,
    this.expirationDate,
    this.isExpired,
  });

  /// Whether the product has an expiration date set.
  bool get hasExpiration => expirationDate != null;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductEntity && id == other.id;

  @override
  int get hashCode => id.hashCode;

  /// Convert to a display-friendly string for the product type.
  String get productTypeDisplay {
    switch (productType) {
      case ProductType.packaged:
        return 'Packaged';
      case ProductType.organic:
        return 'Organic';
    }
  }

  /// Format expiration date as "Expires in X days" or a relative string.
  String get expirationDisplay {
    if (expirationDate == null) return '';
    
    final now = DateTime.now();
    final diff = expirationDate!.difference(now).inDays;
    
    if (diff < 0) return 'Expired ${-diff} day${-diff != 1 ? 's' : ''} ago';
    if (diff == 0) return 'Expires today';
    if (diff == 1) return 'Expires tomorrow';
    return 'Expires in $diff days';
  }

  /// Create a copy with updated fields.
  ProductEntity copyWith({
    String? id,
    String? name,
    ProductType? productType,
    int? estimatedDaysRemaining,
    DateTime? expirationDate,
    bool? isExpired,
  }) {
    return ProductEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      productType: productType ?? this.productType,
      estimatedDaysRemaining: estimatedDaysRemaining ?? this.estimatedDaysRemaining,
      expirationDate: expirationDate ?? this.expirationDate,
      isExpired: isExpired ?? this.isExpired,
    );
  }

  @override
  String toString() => 'ProductEntity(id: $id, name: $name)';
}
