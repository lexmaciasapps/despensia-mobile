/// Domain entity representing an inventory item in the Despensia pantry.
/// 
/// Mirrors the backend [InventoryItem] schema from the OpenAPI spec:
/// - id (UUID)
/// - productId — nullable, links to a catalog product if known
/// - name — human-readable label for this stock entry
/// - quantity — integer count of items in stock
/// - unit — measurement unit (e.g. "kg", "litros", "unidades")
/// - location — physical storage location hint
class InventoryItemEntity {
  final String id;
  final String? productId;
  final String name;
  final int quantity;
  final String unit;
  final String location;

  const InventoryItemEntity({
    required this.id,
    this.productId,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.location,
  });

  /// Create a copy with updated fields.
  InventoryItemEntity copyWith({
    String? id,
    String? productId,
    String? name,
    int? quantity,
    String? unit,
    String? location,
  }) {
    return InventoryItemEntity(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      location: location ?? this.location,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InventoryItemEntity && id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'InventoryItemEntity(id: $id, name: $name)';
}
