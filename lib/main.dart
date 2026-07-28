import 'package:flutter/material.dart';
import 'package:despensia_mobile/core/theme/app_theme.dart';
import 'package:despensia_mobile/features/auth/presentation/screens/login_screen.dart';
import 'package:despensia_mobile/features/auth/presentation/screens/register_screen.dart';
import 'package:despensia_mobile/features/products/presentation/screens/product_detail_screen.dart';
import 'package:despensia_mobile/features/products/presentation/screens/product_list_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

@pragma('vm:entry-point')
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    const ProviderScope(
      child: DespensiaApp(),
    ),
  );
}

class DespensiaApp extends ConsumerWidget {
  const DespensiaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brightness = Theme.of(context).brightness;
    final theme = brightness == Brightness.dark
        ? AppTheme.buildDarkTheme()
        : AppTheme.buildLightTheme();

    return MaterialApp(
      title: 'Despensia',
      debugShowCheckedModeBanner: false,
      theme: theme,
      darkTheme: AppTheme.buildDarkTheme(),
      themeMode: ThemeMode.system,

      home: const LoginScreen(), // Start with login screen.

      routes: {
        '/register': (_) => const RegisterScreen(),
        '/products': (_) => const ProductListScreen(),
      },

      onGenerateRoute: (settings) {
        final path = settings.name ?? '';

        // Handle /product/:id dynamic route — extract the ID from the path.
        if (path.startsWith('/product/')) {
          final id = path.substring('/product/'.length);
          return MaterialPageRoute(
            builder: (_) => ProductDetailScreen(productId: id),
          );
        }

        return null;
      },
    );
  }
}
