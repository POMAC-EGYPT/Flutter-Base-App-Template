abstract class ApiConfig {
  /// Replace with your actual API base url.
  static const String baseUrl = 'https://api.example.com';

  static const Duration connectTimeout = Duration(seconds: 20);
  static const Duration sendTimeout = Duration(seconds: 20);
  static const Duration receiveTimeout = Duration(seconds: 20);

  static const Map<String, String> defaultHeaders = {
    'Accept': 'application/json',
  };
}

