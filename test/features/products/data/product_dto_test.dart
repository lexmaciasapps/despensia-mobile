import 'package:flutter_test/flutter_test.dart';
import 'package:despensia_mobile/features/products/data/dtos/product_dto.dart';

void main() {
  group('ProductItemDto', () {
    test('fromJson maps all fields correctly', () {
      final json = {
        'id': 'prod-uuid-123',
        'name': 'Organic Milk',
        'productType': 'ORGANIC',
        'estimatedDaysRemaining': 5,
        'expirationDate': '2026-08-15',
        'isExpired': false,
      };

      final dto = ProductItemDto.fromJson(json);

      expect(dto.id, equals('prod-uuid-123'));
      expect(dto.name, equals('Organic Milk'));
      expect(dto.productTypeRaw, equals('ORGANIC'));
      expect(dto.estimatedDaysRemaining, equals(5));
      expect(dto.expirationDateStr, equals('2026-08-15'));
      expect(dto.isExpired, isFalse);
    });

    test('fromJson defaults empty string for missing id and name', () {
      final json = <String, dynamic>{};
      final dto = ProductItemDto.fromJson(json);

      expect(dto.id, equals(''));
      expect(dto.name, equals(''));
    });

    test('productType returns "organic" for ORGANIC raw value', () {
      const dto = ProductItemDto(
        id: '1', name: 'X', productTypeRaw: 'ORGANIC',
      );
      expect(dto.productType, equals('organic'));
    });

    test('productType returns "packaged" for PACKAGED raw value', () {
      const dto = ProductItemDto(
        id: '1', name: 'X', productTypeRaw: 'PACKAGED',
      );
      expect(dto.productType, equals('packaged'));
    });

    test('productType defaults to "packaged" for unknown values', () {
      const dto = ProductItemDto(
        id: '1', name: 'X', productTypeRaw: 'UNKNOWN_TYPE',
      );
      expect(dto.productType, equals('packaged'));
    });
  });

  group('ProductPageDto', () {
    test('fromJson maps content list and pagination fields', () {
      final json = {
        'content': [
          {'id': '1', 'name': 'Milk', 'productType': 'ORGANIC'},
          {'id': '2', 'name': 'Bread', 'productType': 'PACKAGED'},
        ],
        'totalPages': 5,
        'totalElements': 97,
        'size': 20,
        'number': 1,
      };

      final page = ProductPageDto.fromJson(json);

      expect(page.content.length, equals(2));
      expect(page.totalPages, equals(5));
      expect(page.totalElements, equals(97));
      expect(page.size, equals(20));
      expect(page.number, equals(1));
    });

    test('fromJson handles empty content list', () {
      final json = <String, dynamic>{
        'content': [],
        'totalPages': 0,
        'totalElements': 0,
        'size': 20,
        'number': 0,
      };

      final page = ProductPageDto.fromJson(json);

      expect(page.content.isEmpty, isTrue);
      expect(page.hasNext, isFalse);
    });

    test('fromJson handles null content (defaults to empty)', () {
      final json = <String, dynamic>{
        'totalPages': 0,
        'totalElements': 0,
        'size': 20,
        'number': 0,
      };

      final page = ProductPageDto.fromJson(json);

      expect(page.content.isEmpty, isTrue);
    });

    test('hasNext returns true when there are more pages', () {
      const page = ProductPageDto(
        content: [], totalPages: 5, totalElements: 100, size: 20, number: 0,
      );
      expect(page.hasNext, isTrue);

      final lastPage = const ProductPageDto(
        content: [], totalPages: 5, totalElements: 100, size: 20, number: 4,
      );
      expect(lastPage.hasNext, isFalse);
    });
  });
}
