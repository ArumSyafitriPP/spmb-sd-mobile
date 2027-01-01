class ApiConfig {
  ApiConfig._();

  static const String emulatorBaseUrl = 'http://10.0.2.2:8000';

  static const String desktopBaseUrl = 'http://127.0.0.1:8000';

  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: emulatorBaseUrl,
  );
}