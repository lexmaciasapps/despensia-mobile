class AppConfig {
  // Change this to your backend URL in production:
  static const String apiUrl = 'http://localhost:8080/api';

  // LM Studio endpoint for scanning (if running locally):
  static const String lmStudioUrl = 'http://localhost:1234/v1/chat/completions';

  /// TODO: Set to `false` once the backend JWT auth phase is complete.
  /// When `true`, login/register are simulated locally without calling the API.
  /// This allows development and testing of the UI before the auth interceptor
  /// and token storage logic are implemented on both client and server sides.
  static const bool useMockAuth = true;

  // TODO: Implement real JWT authentication flow once backend returns tokens.
  // Steps when ready:
  //   1. Set AppConfig.useMockAuth = false
  //   2. Store token in auth_state_provider on successful login/register
  //   3. Add Dio interceptor that reads token from storage and attaches as Bearer header
  //   4. Update AuthRepositoryImpl to return token alongside UserEntity
}
