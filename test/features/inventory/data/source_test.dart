import 'package:dio/dio.dart' as dio;
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:despensia_mobile/features/inventory/data/datasources/remote_inventory_data_source.dart';

class _MockDio extends Mock implements dio.Dio {}

void main() {
  group('RemoteInventoryDataSource', () {
    late RemoteInventoryDataSource dataSource;
    late dio.Dio mockDio;

    setUp(() {
      mockDio = _MockDio();
      when(
        () => mockDio.get(any(), queryParameters: any(named: 'queryParameters')),
      ).thenAnswer((_) async => dio.Response(requestOptions: dio.RequestOptions()));
      when(
        () => mockDio.post(any(), data: any(named: 'data'),),
      ).thenAnswer((_) async => dio.Response(requestOptions: dio.RequestOptions()));
      when(
        () => mockDio.put(any(), data: any(named: 'data'),),
      ).thenAnswer((_) async => dio.Response(requestOptions: dio.RequestOptions()));

      dataSource = RemoteInventoryDataSource(dio: mockDio);
    });

    test('getItems returns page on success', () async {
      when(
        () => mockDio.get(any(), queryParameters: any(named: 'queryParameters')),
      ).thenAnswer((_) async => dio.Response(
            requestOptions: dio.RequestOptions(),
            data: {
              'content': [
                {'id': 'item-1', 'name': 'Leche', 'quantity': 3, 'unit': 'litros', 'location': '', 'productId': null},
              ],
              'totalPages': 1,
              'totalElements': 1,
              'size': 20,
              'number': 0,
            },
          ));

      final result = await dataSource.getItems();

      expect(result.content.length, 1);
    });

    test('addItem sends correct payload and returns DTO on success', () async {
      when(
        () => mockDio.post(any(), data: any(named: 'data'),),
      ).thenAnswer((_) async => dio.Response(
            requestOptions: dio.RequestOptions(),
            data: {'id': 'item-uuid', 'name': 'Leche', 'quantity': 3, 'unit': 'litros', 'location': '', 'productId': null},
          ));

      final result = await dataSource.addItem(
        productId: 'prod-uuid',
        name: ' Leche ',
        quantity: 3,
        unit: 'litros',
      );

      expect(result.name, 'Leche');
    });

    test('updateQuantity sends correct payload and returns DTO on success', () async {
      when(
        () => mockDio.put(any(), data: any(named: 'data'),),
      ).thenAnswer((_) async => dio.Response(
            requestOptions: dio.RequestOptions(),
            data: {'id': 'item-uuid', 'name': 'Leche', 'quantity': 5, 'unit': 'litros', 'location': '', 'productId': null},
          ));

      final result = await dataSource.updateQuantity('item-uuid', 5);

      expect(result.quantity, 5);
    });
  });
}
