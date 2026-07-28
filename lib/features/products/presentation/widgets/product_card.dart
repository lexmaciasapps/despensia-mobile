import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:despensia_mobile/core/theme/app_theme.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_entity.dart';
import 'package:despensia_mobile/features/products/presentation/widgets/expiry_badge.dart';

/// A card widget displaying a product's name, expiration status, and type badge.
class ProductCard extends StatelessWidget {
  /// The product to display in this card.
  final ProductEntity product;

  /// Optional callback when the card is tapped.
  final VoidCallback? onTap;

  /// Optional URL for the product image (from backend).
  final String? imageUrl;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    // Determine expiry text color.
    bool isCritical = product.isExpired == true || (product.estimatedDaysRemaining != null && product.estimatedDaysRemaining! < 0);
    bool isExpiringSoon = !isCritical && product.estimatedDaysRemaining != null && product.estimatedDaysRemaining! <= 3;

    final expirationColor = isCritical ? AppTheme.errorColor : (isExpiringSoon ? const Color(0xFFFF9800) : AppTheme.onSurfaceVariantColor);
    final displayText = product.expirationDisplay.isEmpty || !product.hasExpiration ? 'No date' : product.expirationDisplay;

    return Card(
      elevation: 1,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Product image placeholder.
              SizedBox(
                width: 56,
                height: 56,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: imageUrl != null && imageUrl!.isNotEmpty
                      ? CachedNetworkImage(
                          imageUrl: imageUrl!,
                          placeholder: (_, __) => Container(color: AppTheme.outlineColor.withOpacity(0.3)),
                          errorWidget: (_, __, ___) => _placeholderIcon(),
                        )
                      : _placeholderIcon(),
                ),
              ),

              const SizedBox(width: 12),

              // Product info column.
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: AppTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        // Type badge.
                        ChipTheme(
                          data: ChipTheme.of(context).copyWith(
                            selectedColor: AppTheme.primary,
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppTheme.primary.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              product.productTypeDisplay,
                              style: TextStyle(color: AppTheme.primary, fontSize: 11, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        // Expiry badge.
                        Expanded(child: ExpiryBadge(product: product)),
                      ],
                    ),
                  ],
                ),
              ),

              // Expiration text on the right side (always visible).
              Text(
                displayText,
                style: AppTheme.bodyMedium.copyWith(color: expirationColor),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Placeholder icon widget for missing product images.
  static Widget _placeholderIcon() {
    return Icon(Icons.inventory_2_outlined, size: 28, color: AppTheme.onSurfaceVariantColor);
  }
}
