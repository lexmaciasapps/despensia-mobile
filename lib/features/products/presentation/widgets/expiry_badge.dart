import 'package:flutter/material.dart';
import 'package:despensia_mobile/core/theme/app_theme.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_entity.dart';

/// A small chip/badge that encodes a product's expiry urgency with color coding.
///
/// Color semantics:
/// - Green (#4CAF50) for >7 days remaining (fresh).
/// - Pink (#F48FB1) for 3–7 days (expiring soon).
/// - Red (#E53935) for <3 days or expired.
class ExpiryBadge extends StatelessWidget {
  /// The product whose expiry to display.
  final ProductEntity product;

  const ExpiryBadge({super.key, required this.product});

  /// Determine the urgency color based on remaining days.
  static Color _urgencyColor(ProductEntity p) {
    if (p.isExpired == true || (p.estimatedDaysRemaining != null && p.estimatedDaysRemaining! < 0)) {
      return AppTheme.errorColor; // red — expired or past expiry
    }

    final days = p.estimatedDaysRemaining ?? 365; // assume far future if unknown

    if (days <= 3) return AppTheme.errorColor;       // red — critical
    if (days <= 7) return AppTheme.secondary;         // pink — expiring soon
    return AppTheme.tertiary;                          // green — fresh
  }

  /// Build a short label string for the badge.
  static String _label(ProductEntity p) {
    final days = p.estimatedDaysRemaining;
    if (days == null || days < 0) return 'Expired';
    final plural = days != 1 ? 's' : '';
    if (days <= 3) return '$days day$plural left';
    if (days <= 7) return 'Expiring soon';
    return '${p.hasExpiration ? p.expirationDisplay : "No date"}';
  }

  @override
  Widget build(BuildContext context) {
    final color = _urgencyColor(product);
    final label = _label(product);

    // Respect reduced-motion accessibility — adjust alpha based on theme brightness.
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final chipBg = isDark ? color.withOpacity(0.25) : color.withOpacity(0.12);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: chipBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}
