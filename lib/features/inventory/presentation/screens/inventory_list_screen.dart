import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:despensia_mobile/features/inventory/domain/entities/inventory_item_entity.dart';
import 'package:despensia_mobile/features/inventory/presentation/providers/inventory_list_provider.dart';

/// Main inventory screen showing a list of items with inline quantity stepper.
class InventoryListScreen extends ConsumerStatefulWidget {
  const InventoryListScreen({super.key});

  @override
  ConsumerState<InventoryListScreen> createState() => _InventoryListScreenState();
}

class _InventoryListScreenState extends ConsumerState<InventoryListScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      final notifier = ref.read(inventoryListProvider.notifier);
      // Simple infinite scroll: just refresh on bottom reach.
      notifier.fetchItems();
    }
  }

  @override
  Widget build(BuildContext context) {
    final asyncValue = ref.watch(inventoryListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventario'),
        centerTitle: true,
      ),
      body: asyncValue.when(
        data: (items) => _buildItemList(items),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error: $error', style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => ref.read(inventoryListProvider.notifier).fetchItems(),
                child: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildItemList(List<InventoryItemEntity> items) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.inventory_2_outlined, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text('No hay items en el inventario', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey)),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      itemCount: items.length + 1, // +1 for loading indicator at bottom (simplified)
      itemBuilder: (context, index) {
        if (index >= items.length) {
          return const SizedBox.shrink(); // placeholder — real pagination would show loader here
        }

        final item = items[index];
        return _InventoryItemCard(
          name: item.name,
          quantity: item.quantity,
          unit: item.unit,
          location: item.location,
          onQuantityChanged: (newQty) {
            ref.read(inventoryListProvider.notifier).updateQuantity(item.id, newQty);
          },
        );
      },
    );
  }
}

/// Reusable card for an inventory item with inline quantity stepper.
class _InventoryItemCard extends StatelessWidget {
  final String name;
  final int quantity;
  final String unit;
  final String location;
  final ValueChanged<int> onQuantityChanged;

  const _InventoryItemCard({
    required this.name,
    required this.quantity,
    required this.unit,
    required this.location,
    required this.onQuantityChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            // Icon placeholder — could be a product image or category icon
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.inventory_2_outlined, size: 24),
            ),
            const SizedBox(width: 16),
            // Name and location info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  if (location.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(location, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey)),
                  ],
                ],
              ),
            ),
            // Quantity stepper — inline edit
            _QuantityStepper(
              quantity: quantity,
              unit: unit,
              onChanged: onQuantityChanged,
            ),
          ],
        ),
      ),
    );
  }
}

/// Inline quantity stepper widget for editing inventory quantities.
class _QuantityStepper extends StatelessWidget {
  final int quantity;
  final String unit;
  final ValueChanged<int> onChanged;

  const _QuantityStepper({
    required this.quantity,
    required this.unit,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Decrease button
        InkWell(
          onTap: quantity > 0 ? () => onChanged(quantity - 1) : null,
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              border: Border.all(color: Theme.of(context).colorScheme.outline),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.remove, size: 16),
          ),
        ),
        // Quantity display
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Text('$quantity $unit', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500)),
        ),
        // Increase button
        InkWell(
          onTap: () => onChanged(quantity + 1),
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              border: Border.all(color: Theme.of(context).colorScheme.outline),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.add, size: 16),
          ),
        ),
      ],
    );
  }
}
