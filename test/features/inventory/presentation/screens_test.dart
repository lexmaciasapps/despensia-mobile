import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:despensia_mobile/features/inventory/presentation/screens/inventory_list_screen.dart' as inventory;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('InventoryListScreen widget tests', () {
    testWidgets('renders app bar with title "Inventario"', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: inventory.InventoryListScreen())),
      );

      expect(find.text('Inventario'), findsOneWidget);
    });

    testWidgets('shows loading indicator initially', (tester) async {
      // The screen shows loading first while fetching from provider.
      await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: inventory.InventoryListScreen())),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('renders after settle', (tester) async {
      // After settling, should show error state or empty list.
      await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: inventory.InventoryListScreen())),
      );

      await tester.pumpAndSettle();

      expect(find.textContaining('Error'), findsOneWidget);
    });
  });
}
