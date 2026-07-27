import 'package:dio/dio.dart';
import '../../config/app_config.dart';
import '../auth/user_model.dart';

class AuthService {
  final Dio _dio;

  AuthService(this._dio);

  Future<UserModel> login(String email, String password) async {
    final response = await _dio.post(
      '${AppConfig.apiUrl}/auth/login',
      data: {'email': email, 'password': password},
    );

    if (response.statusCode == 200 && response.data != null) {
      return UserModel.fromJson(response.data as Map<String, dynamic>);
    }

    throw Exception('Login failed with status ${response.statusCode}');
  }

  Future<UserModel> register(String email, String password) async {
    final response = await _dio.post(
      '${AppConfig.apiUrl}/auth/register',
      data: {'email': email, 'password': password},
    );

    if (response.statusCode == 201 && response.data != null) {
      return UserModel.fromJson(response.data as Map<String, dynamic>);
    }

    throw Exception('Registration failed with status ${response.statusCode}');
  }
}
