import 'package:flutter/material.dart';
import 'package:despensia_mobile/core/theme/app_theme.dart';
import 'package:despensia_mobile/features/pages/home/home_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(
    const ProviderScope(
      child: DespensiaApp(),
    ),
  );
}

class DespensiaApp extends StatelessWidget {
  const DespensiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Despensia',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: AppTheme.mode,
      home: const HomePage(),
    );
  }
}
