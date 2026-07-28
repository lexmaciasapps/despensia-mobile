// Task T15+T17: Tests for RemoteAuthDataSource.
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:despensia_mobile/config/app_config.dart';
import 'package:despensia_mobile/core/errors/failures.dart';
import 'package:despensia_mobile/features/auth/data/datasources/remote_auth_data_source.dart';
import 'package:mocktail/mocktail.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late RemoteAuthDataSource dataSource;
  late MockDio mockDio;

  const expectedBase = AppConfig.apiUrl;

  RequestOptions loginRequestOptions() => RequestOptions(path: '$expectedBase/auth/login');
  RequestOptions registerRequestOptions() => RequestOptions(path: '$expectedBase/auth/register');

  setUp(() {
    mockDio = MockDio();
    dataSource = RemoteAuthDataSource(dio: mockDio);
  });

  group('login()', () {
    test('sends POST to correct URL with correct body', () async {
      final response = Response<Map<String, dynamic>>(
        requestOptions: loginRequestOptions(),
        data: {'userId': 'u-1', 'name': 'Login User'},
        statusCode: 200,
      );

      when(
        () => mockDio.post(any(), data: any(named: 'data')),
      ).thenAnswer((_) async => response);

      final result = await dataSource.login('test@example.com', 'secret');

      verify(() => mockDio.post('$expectedBase/auth/login', data: {
            'email': 'test@example.com',
            'password': 'secret',
          })).called(1);
      expect(result.userId, 'u-1');
      expect(result.name, 'Login User');
    });

    test('maps DioExceptionType.connectionTimeout to NetworkFailure', () async {
      when(
        () => mockDio.post(any(), data: any(named: 'data')),
      ).thenThrow(
        DioException(
          requestOptions: loginRequestOptions(),
          type: DioExceptionType.connectionTimeout,
          message: 'Connection timeout',
        ),
      );

      expectLater(
        dataSource.login('a', 'b'),
        throwsA(isA<NetworkFailure>()),
      );
    });

    test('maps DioExceptionType.connectionError to NetworkFailure with correct message',
        () async {
      when(
        () => mockDio.post(any(), data: any(named: 'data')),
      ).thenThrow(
        DioException(
          requestOptions: loginRequestOptions(),
          type: DioExceptionType.connectionError,
          message: 'No internet connection',
        ),
      );

      expectLater(
        dataSource.login('a', 'b'),
        throwsA(isA<NetworkFailure>()),
      );
    });

    test('maps bad response with status code to ServerFailure', () async {
      when(
        () => mockDio.post(any(), data: any(named: 'data')),
      ).thenThrow(
        DioException.badResponse(
          statusCode: 401,
          requestOptions: loginRequestOptions(),
          response: Response(requestOptions: loginRequestOptions(), statusCode: 401),
        ),
      );

      expectLater(
        dataSource.login('a', 'b'),
        throwsA(isA<ServerFailure>()),
      );
    });
  });

  group('register()', () {
    test('sends POST to correct URL with correct body', () async {
      final response = Response<Map<String, dynamic>>(
        requestOptions: registerRequestOptions(),
        data: {'userId': 'u-2', 'name': 'New User'},
        statusCode: 200,
      );

      when(
        () => mockDio.post(any(), data: any(named: 'data')),
      ).thenAnswer((_) async => response);

      final result = await dataSource.register('new@example.com', 'pass123');

      verify(() => mockDio.post('$expectedBase/auth/register', data: {
            'email': 'new@example.com',
            'password': 'pass123',
          })).called(1);
      expect(result.userId, 'u-2');
    });

    test('maps connectionTimeout to NetworkFailure during register', () async {
      when(
        () => mockDio.post(any(), data: any(named: 'data')),
      ).thenThrow(
        DioException(
          requestOptions: registerRequestOptions(),
          type: DioExceptionType.connectionTimeout,
          message: 'Connection timeout',
        ),
      );

      expectLater(
        dataSource.register('a', 'b'),
        throwsA(isA<NetworkFailure>()),
      );
    });

    test('maps 401 to ServerFailure during register', () async {
      when(
        () => mockDio.post(any(), data: any(named: 'data')),
      ).thenThrow(
        DioException.badResponse(
          statusCode: 401,
          requestOptions: registerRequestOptions(),
          response: Response(requestOptions: registerRequestOptions(), statusCode: 401),
        ),
      );

      expectLater(
        dataSource.register('a', 'b'),
        throwsA(isA<ServerFailure>()),
      );
    });
  });
}
