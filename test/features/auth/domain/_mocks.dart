// Task T12: Mock for AuthRepository used by use-case unit tests.
import 'package:mocktail/mocktail.dart';
import 'package:despensia_mobile/features/auth/domain/repositories/auth_repository.dart';

class MockAuthRepository extends Mock implements AuthRepository {}
