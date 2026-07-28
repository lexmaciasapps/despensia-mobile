// ignore_for_file: deprecated_member_use — withOpacity used for visual consistency across the app.

// ignore_for_file: prefer_const_constructors, omit_local_variable_types, unnecessary_string_interpolations — info-level hints accepted during development.

import 'package:flutter/material.dart';
import 'package:despensia_mobile/core/theme/app_theme.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_entity.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_type.dart';
import 'package:despensia_mobile/features/products/presentation/widgets/expiry_badge.dart';

/// Product detail screen — shows full product info with action tabs.
class ProductDetailScreen extends StatelessWidget {
  /// The product ID from the route parameter.
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    // In production this would watch a provider to fetch by ID.
    // For now use mock data for display purposes only.
    final product = _getMockProduct(productId);

    if (product == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Not Found')),
        body: Center(child: Text('Product "$productId" not found', style: AppTheme.bodyLarge)),
      );
    }

    final isExpiringSoon = product.estimatedDaysRemaining != null && product.estimatedDaysRemaining! <= 7;
    final isExpired = product.isExpired == true || (product.estimatedDaysRemaining != null && product.estimatedDaysRemaining! < 0);

    // Badge color logic.
    Color badgeColor;
    if (isExpired) {
      badgeColor = AppTheme.errorColor;
    } else if (isExpiringSoon) {
      badgeColor = AppTheme.secondary;
    } else {
      badgeColor = AppTheme.tertiary;
    }

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Product Details'),
        backgroundColor: const Color(0xFF1E1E3C),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero image placeholder.
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: AppTheme.outlineColor.withOpacity(0.3),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(child: Icon(Icons.inventory_2_outlined, size: 64, color: AppTheme.onSurfaceVariantColor)),
            ),

            const SizedBox(height: 16),

            // Product name headline.
            Text(product.name, style: AppTheme.headlineMedium.copyWith(fontSize: 28)),

            const SizedBox(height: 8),

            // Type badge row.
            Row(
              children: [
                ChipTheme(
                  data: ChipTheme.of(context).copyWith(selectedColor: AppTheme.primary),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(product.productTypeDisplay, style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w600)),
                  ),
                ),

                const SizedBox(width: 8),

                // Expiry badge.
                ExpiryBadge(product: product),
              ],
            ),

            const SizedBox(height: 24),

            // Action tabs — "Container" and "Edit".
            Row(
              children: [
                Expanded(
                  child: _ActionButton(label: 'Container', icon: Icons.inventory_2_outlined, onTap: () {}),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ActionButton(label: 'Edit', icon: Icons.edit_outlined, onTap: () {}),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Details card.
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Details', style: AppTheme.headlineMedium.copyWith(fontSize: 18)),
                    const SizedBox(height: 12),

                    _detailRow('Expiration Date', product.expirationDisplay.isEmpty ? 'No date set' : product.expirationDisplay),
                    const Divider(),
                    _statusBadge(
                      'Status',
                      isExpired ? 'Expired' : (isExpiringSoon ? 'Expiring Soon' : 'Fresh'),
                      badgeColor,
                    ),

                    if (product.estimatedDaysRemaining != null) ...[
                      const Divider(),
                      _detailRow(
                        'Estimated Days Remaining',
                        product.isExpired == true || product.estimatedDaysRemaining! < 0
                            ? '${-product.estimatedDaysRemaining!} days ago'
                            : '${product.estimatedDaysRemaining} day${product.estimatedDaysRemaining! != 1 ? 's' : ''}',
                      ),
                    ],

                    const Divider(),
                    _detailRow('Product ID', product.id),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // FAB for quick actions.
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Edit product coming soon')));
        },
        label: const Row(children: [Icon(Icons.edit_outlined), SizedBox(width: 6), Text('Quick Edit')]),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FilledButton.icon(
          onPressed: () {
            // TODO: Delete confirmation dialog (future slice).
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Delete coming soon')));
          },
          style: FilledButton.styleFrom(foregroundColor: Colors.white, backgroundColor: AppTheme.errorColor),
          icon: const Icon(Icons.delete_outline),
          label: const Text('Remove Product'),
        ),
      ),
    );
  }

  /// Fetch a mock product by ID (for development only).
  static ProductEntity? _getMockProduct(String id) {
    // Build from raw values since this is dev-only data.
    final Map<String, dynamic> mockData = {
      '1': {'name': 'Leche Entera', 'type': 'organic', 'days': 3},
      '2': {'name': 'Pan Integral', 'type': 'packaged', 'days': 7},
      '3': {'name': 'Yogurt Natural', 'type': 'organic', 'days': -1},
    };

    final data = mockData[id];
    if (data == null) return null;

    // ignore: avoid_as
    return ProductEntity(
      id: id,
      name: data['name'] as String,
      productType: _parseProductType(data['type'] as String),
      estimatedDaysRemaining: data['days'] as int?,
    );
  }

  /// Parse a string to domain [ProductType] enum (dev-only helper).
  static ProductType _parseProductType(String type) {
    switch (type.toLowerCase()) {
      case 'organic': return ProductType.organic;
      default: return ProductType.packaged;
    }
  }

  /// Helper for a detail row with label + value.
  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTheme.bodyMedium.copyWith(color: AppTheme.onSurfaceVariantColor)),
          Text(value, style: AppTheme.bodyMedium),
        ],
      ),
    );
  }

  /// Helper for a status badge row.
  Widget _statusBadge(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTheme.bodyMedium.copyWith(color: AppTheme.onSurfaceVariantColor)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Color(color.value | 0x1F000000).withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(value, style: TextStyle(color: color, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

/// A styled action button for the detail screen tabs.
class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionButton({required this.label, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonalIcon(
      onPressed: onTap,
      icon: Icon(icon),
      label: Text(label),
      style: ButtonStyle(
        padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 14)),
        shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
      ),
    );
  }
}
