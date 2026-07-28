import 'package:dio/dio.dart';
import 'package:despensia_mobile/config/app_config.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Riverpod provider that returns a configured [Dio] client.
///
/// The Dio instance shares a single base URL ([AppConfig.apiUrl]) and
/// sensible timeout defaults so every repository uses identical settings.
final dioProvider = Provider<Dio>((ref) {
  return Dio(
    BaseOptions(
      baseUrl: AppConfig.apiUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );
});
