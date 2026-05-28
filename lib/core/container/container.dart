// File: lib/core/container/container.dart

import '../api/api_client.dart';
import '../api/api_config.dart';
import '../contracts/index.dart';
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
    final ApiClient apiClient = ApiClient(ApiConfig.defaultConfig);
    final AuthStore authStore = AuthStore();
    final EventBusService eventBus = EventBusService();
    final StorageService storage = StorageService();

    registry.register('api_client', apiClient);
    registry.register('api_contract', apiClient as ApiContract);
    registry.register('auth_store', authStore);
    registry.register('auth_contract', authStore as AuthContract);
    registry.register('app_store', AppStore());
    registry.register('lifecycle_store', LifecycleStore());
    registry.register('module_store', ModuleStore());
    registry.register('event_bus', eventBus);
    registry.register('event_bus_contract', eventBus as EventBusContract);
    registry.register('storage_service', storage);
    registry.register('storage_contract', storage as StorageContract);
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
