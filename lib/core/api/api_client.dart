// File: lib/core/api/api_client.dart
import 'api_config.dart';

class ApiClient {
  ApiClient(this.config);

  final ApiConfig config;

  Future<Map<String, Object?>> get(String path) async {
    return <String, Object?>{
      'ok': true,
      'base_url': config.baseUrl,
      'path': path,
    };
  }
}
