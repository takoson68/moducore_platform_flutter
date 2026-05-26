class ApiConfig {
  const ApiConfig({required this.baseUrl, this.timeoutMs = 10000});

  final String baseUrl;
  final int timeoutMs;

  static const ApiConfig defaultConfig = ApiConfig(
    baseUrl: 'https://example.com/api',
  );
}
