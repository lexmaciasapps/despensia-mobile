// Task T14+T17: Tests for auth data-layer DTOs.
import 'package:flutter_test/flutter_test.dart';
import 'package:despensia_mobile/features/auth/data/dtos/login_request_dto.dart';
import 'package:despensia_mobile/features/auth/data/dtos/register_request_dto.dart';
import 'package:despensia_mobile/features/auth/data/dtos/auth_response_dto.dart';

void main() {
  group('LoginRequestDto', () {
    test('toJson maps email and password correctly', () {
      const dto = LoginRequestDto(email: 'test@example.com', password: 'secret123');

      expect(dto.toJson(), {'email': 'test@example.com', 'password': 'secret123'});
    });

    test('fromJson reconstructs the DTO', () {
      final json = <String, dynamic>{'email': 'user@test.com', 'password': 'pass456'};

      final dto = LoginRequestDto.fromJson(json);

      expect(dto.email, 'user@test.com');
      expect(dto.password, 'pass456');
    });
  });

  group('RegisterRequestDto', () {
    test('toJson maps email and password correctly', () {
      const dto = RegisterRequestDto(email: 'new@example.com', password: 'reg789');

      expect(dto.toJson(), {'email': 'new@example.com', 'password': 'reg789'});
    });

    test('fromJson reconstructs the DTO', () {
      final json = <String, dynamic>{'email': 'reg@test.com', 'password': 'pass012'};

      final dto = RegisterRequestDto.fromJson(json);

      expect(dto.email, 'reg@test.com');
      expect(dto.password, 'pass012');
    });
  });

  group('AuthResponseDto', () {
    test('fromJson with all fields', () {
      const json = <String, dynamic>{'userId': 'u-42', 'name': 'Despensia User', 'token': 'jwt-token-here'};

      final dto = AuthResponseDto.fromJson(json);

      expect(dto.userId, 'u-42');
      expect(dto.name, 'Despensia User');
      expect(dto.token, 'jwt-token-here');
    });

    test('fromJson with missing token defaults to null', () {
      const json = <String, dynamic>{'userId': 'u-99', 'name': 'No Token'};

      final dto = AuthResponseDto.fromJson(json);

      expect(dto.token, isNull);
      expect(dto.userId, 'u-99');
    });

    test('fromJson with null userId/name falls back to empty string', () {
      const json = <String, dynamic>{'userId': null, 'name': null};

      final dto = AuthResponseDto.fromJson(json);

      expect(dto.userId, '');
      expect(dto.name, '');
    });
  });
}
