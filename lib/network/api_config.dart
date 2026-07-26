class ApiConfig {
  ApiConfig._();

  // Headers
  static Map<String, String> get defaultHeaders => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // Timeouts
  static const Duration connectTimeout = Duration(minutes: 3);
  static const Duration receiveTimeout = Duration(minutes: 3);

  // Base URL for API
  static const String baseUrl = 'https://'; // Local url

  /// API Endpoints
}
