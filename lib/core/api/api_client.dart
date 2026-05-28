// File: lib/core/api/api_client.dart

import 'api_config.dart';
import '../contracts/index.dart';

class ApiClient implements ApiContract {
  ApiClient(this.config);

  final ApiConfig config;

  @override
  Future<Map<String, Object?>> get(String path) async {
    return <String, Object?>{
      'ok': true,
      'base_url': config.baseUrl,
      'path': path,
    };
  }
}
