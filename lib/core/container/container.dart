// File: lib/core/container/container.dart
import '../api/api_client.dart';
import '../api/api_config.dart';
import '../stores/app_store.dart';
import '../stores/auth_store.dart';
import '../utils/logger.dart';
import 'service_registry.dart';

class AppContainer {
  AppContainer._(this.registry);

  final ServiceRegistry registry;

  factory AppContainer.buildDefault() {
    final ServiceRegistry registry = ServiceRegistry();

    registry.register('logger', Logger());
    registry.register('api_client', ApiClient(ApiConfig.defaultConfig));
    registry.register('auth_store', AuthStore());
    registry.register('app_store', AppStore());

    return AppContainer._(registry);
  }
}
