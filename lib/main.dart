import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../src/api/dio_client.dart';
import '../features/pages/home/home_page.dart';

void main() {
  runApp(const DespensiaApp());
}

class DespensiaApp extends StatelessWidget {
  const DespensiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DioClient()),
      ],
      child: MaterialApp(
        title: 'Despensia',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: Colors.green.shade600,
          brightness: Brightness.light,
          useMaterial3: true,
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
          ),
        ),
        darkTheme: ThemeData(
          colorSchemeSeed: Colors.green.shade400,
          brightness: Brightness.dark,
          useMaterial3: true,
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
          ),
        ),
        themeMode: ThemeMode.system,
        home: const HomePage(),
      ),
    );
  }
}
