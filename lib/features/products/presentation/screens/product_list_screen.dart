// ignore_for_file: deprecated_member_use — withOpacity used for visual consistency across the app. prefer_const_constructors info-level hints are acceptable during development.

import 'package:flutter/material.dart';
import 'package:despensia_mobile/core/theme/app_theme.dart';
import 'package:despensia_mobile/features/products/domain/entities/product_entity.dart';
import 'package:despensia_mobile/features/products/presentation/providers/product_list_provider.dart';
import 'package:despensia_mobile/features/products/presentation/widgets/expiry_badge.dart';
import 'package:despensia_mobile/features/products/presentation/widgets/product_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The main product list screen — "My Pantry".
class ProductListScreen extends ConsumerStatefulWidget {
  const ProductListScreen({super.key});

  @override
  ConsumerState<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends ConsumerState<ProductListScreen> {
  final ScrollController _scrollController = ScrollController();
  String _activeFilter = 'All';

  // Filter options matching the dashboard mockup.
  static const List<String> _filters = ['All', 'Packaged', 'Organic'];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Filter products by active filter chip selection.
  List<ProductEntity> get filteredProducts {
    final state = ref.read(productListNotifierProvider);
    final allProducts = state.value?.products ?? [];

    if (_activeFilter == 'All') return allProducts;

    final type = _activeFilter.toLowerCase(); // "packaged" | "organic"
    return allProducts.where((p) => p.productType.name == type).toList();
  }

  /// Count of products expiring within 7 days (not expired).
  int get countExpiringSoon {
    final state = ref.read(productListNotifierProvider);
    final products = state.value?.products ?? [];
    return products.where((p) => p.estimatedDaysRemaining != null && p.estimatedDaysRemaining! <= 7 && !(p.isExpired == true || (p.estimatedDaysRemaining! < 0))).length;
  }

  /// Navigate to product detail screen for a given [product].
  void _navigateToDetail(ProductEntity product) {
    Navigator.pushNamed(
      context,
      '/product/${product.id}',
    );
  }

  @override
  Widget build(BuildContext context) {
    final asyncValue = ref.watch(productListNotifierProvider);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('My Pantry'),
        backgroundColor: const Color(0xFF1E1E3C), // dark header from dashboard mockup.
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: asyncValue.when(
        data: (dataState) => _buildContent(dataState),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) {
          final state = ref.read(productListNotifierProvider);
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.error_outline, size: 48, color: AppTheme.errorColor),
                const SizedBox(height: 16),
                Text('Error loading products', style: AppTheme.titleLarge),
                const SizedBox(height: 8),
                if (state.value?.errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text(state.value!.errorMessage!, textAlign: TextAlign.center, style: AppTheme.bodyMedium),
                  ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => ref.read(productListNotifierProvider.notifier).refresh(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        },
      ),

      // FAB for adding products.
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
        onPressed: () {
          // TODO: Navigate to add-product screen (future slice).
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Add product coming soon')));
        },
        label: const Row(
          children: [Icon(Icons.add), SizedBox(width: 6, height: 12), Text('Add Product')],
        ),
      ),

      bottomNavigationBar: asyncValue.value?.hasMorePages == true && (asyncValue.value!.status != ProductListStatus.loading)
          ? Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(child: CircularProgressIndicator()),
            )
          : null,
    );
  }

  /// Build the main content area (stats + filters + list).
  Widget _buildContent(ProductListState state) {
    final allProducts = List<ProductEntity>.from(state.products);
    final totalItems = filteredProducts.length;
    final expiringSoonCount = countExpiringSoon;

    List<ProductEntity> getFiltered() {
      if (_activeFilter == 'All') return allProducts;
      final type = _activeFilter.toLowerCase();
      return allProducts.where((p) => p.productType.name == type).toList();
    }

    final filtered = getFiltered();

    return RefreshIndicator(
      onRefresh: () => ref.read(productListNotifierProvider.notifier).refresh(),
      child: SingleChildScrollView(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats cards row — two colored containers side by side.
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Row(
                children: [
                  Expanded(
                    child: _StatsCard(
                      title: 'Total Items',
                      value: '$totalItems',
                      color: AppTheme.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatsCard(
                      title: 'Expiring Soon',
                      value: '$expiringSoonCount',
                      color: AppTheme.secondary,
                    ),
                  ),
                ],
              ),
            ),

            // Filter chips row (horizontal scroll).
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 0, 8),
              child: SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _filters.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final filter = _filters[index];
                    final isSelected = filter == _activeFilter;

                    return ChoiceChip(
                      label: Text(filter),
                      selected: isSelected,
                      onSelected: (_) {
                        setState(() => _activeFilter = filter);
                      },
                      backgroundColor: Colors.transparent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    );
                  },
                ),
              ),
            ),

            // Section header for expiring items (when filtered).
            if (_activeFilter == 'All') ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Expiring Soon', style: AppTheme.headlineMedium.copyWith(fontSize: 18)),
                    TextButton(
                      onPressed: () {
                        // TODO: Navigate to filtered expiring view (future slice).
                      },
                      child: const Text('See All'),
                    ),
                  ],
                ),
              ),

              _expiringSoonSection(state),
            ],

            // Product list.
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 80), // bottom pad for FAB clearance.
              child: filtered.isEmpty
                  ? Center(
                      child: Column(
                        children: [
                          Icon(Icons.inventory_2_outlined, size: 64, color: AppTheme.onSurfaceVariantColor.withOpacity(0.5)),
                          const SizedBox(height: 16),
                          Text('No products found', style: AppTheme.bodyLarge.copyWith(color: AppTheme.onSurfaceVariantColor)),
                        ],
                      ),
                    )
                  : ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filtered.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final product = filtered[index];

                        // Detect infinite scroll trigger.
                        if (index == filtered.length - 1 && state.hasMorePages) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            ref.read(productListNotifierProvider.notifier).loadMore();
                          });
                        }

                        return ProductCard(
                          product: product,
                          onTap: () => _navigateToDetail(product),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  /// Small section showing expiring items above the full list.
  Widget _expiringSoonSection(ProductListState state) {
    final expiring = state.products
        .where((p) => p.estimatedDaysRemaining != null && p.estimatedDaysRemaining! <= 7 && !(p.isExpired == true || (p.estimatedDaysRemaining! < 0)))
        .toList();

    if (expiring.isEmpty) return const SizedBox.shrink();

    // Show at most 3 expiring items in the section row, then "See All" link handles the rest.
    final preview = expiring.take(3).toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: SizedBox(
        height: 120,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: preview.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final product = preview[index];

            return GestureDetector(
              onTap: () => _navigateToDetail(product),
              child: Container(
                width: 160,
                decoration: BoxDecoration(
                  color: AppTheme.secondary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTheme.titleLarge.copyWith(fontSize: 14)),
                    const SizedBox(height: 8),
                    ExpiryBadge(product: product),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// A stats card widget shown in the dashboard header row.
class _StatsCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _StatsCard({required this.title, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: AppTheme.displayLarge.copyWith(fontSize: 32)),
          const SizedBox(height: 4),
          Text(title, style: AppTheme.bodyMedium),
        ],
      ),
    );
  }
}
