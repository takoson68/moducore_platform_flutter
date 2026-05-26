// File: lib/core/container/container.dart
import '../api/api_client.dart';
import '../api/api_config.dart';
import '../services/index.dart';
import '../stores/app_store.dart';
import '../stores/auth_store.dart';
import '../stores/lifecycle_store.dart';
import '../stores/module_store.dart';
import '../utils/logger.dart';
import 'service_registry.dart';

class AppContainer {
  AppContainer._(this.registry);

  final ServiceRegistry registry;

  factory AppContainer.buildDefault({required String projectId}) {
    final ServiceRegistry registry = ServiceRegistry();

    registry.register('project_id', projectId);
    registry.register('logger', Logger());
    registry.register('api_client', ApiClient(ApiConfig.defaultConfig));
    registry.register('auth_store', AuthStore());
    registry.register('app_store', AppStore());
    registry.register('lifecycle_store', LifecycleStore());
    registry.register('module_store', ModuleStore());
    registry.register('event_bus', EventBusService());
    registry.register('storage_service', StorageService());
    registry.register('nav_projection_service', const NavProjectionService());

    return AppContainer._(registry);
  }

  void destroy() {
    if (registry.has('event_bus')) {
      registry.resolve<EventBusService>('event_bus').clearAll();
    }
    if (registry.has('storage_service')) {
      registry.resolve<StorageService>('storage_service').clear();
    }
    registry.clear();
  }
}
