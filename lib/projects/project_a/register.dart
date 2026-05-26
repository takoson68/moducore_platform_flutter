// File: lib/projects/project_a/register.dart
import 'package:flutter/widgets.dart';

import '../../core/index.dart';
import '../../world.dart';
import 'modules/index.dart';
import 'modules/module_descriptor.dart';

class ProjectPageProjection {
  const ProjectPageProjection({
    required this.id,
    required this.label,
    required this.page,
  });

  final String id;
  final String label;
  final Widget page;
}

class ProjectARegister {
  const ProjectARegister();

  void _installVisibleModules(
    List<ModuleDescriptor> modules,
    Set<String> visibleSet,
  ) {
    final ModuleRegisterFacade register = ModuleRegisterFacade(
      registry: World.container.registry,
    );

    for (final ModuleDescriptor module in modules) {
      if (!visibleSet.contains(module.id)) {
        continue;
      }

      for (final MapEntry<String, ModuleStoreFactory> entry
          in module.setup.stores.entries) {
        register.store(entry.key, entry.value);
      }

      register.routes(module.setup.routes);

      for (final ModuleUiSlotDescriptor slot in module.setup.uiSlots) {
        register.uiSlot(slot);
      }
    }
  }

  List<ProjectPageProjection> buildPageProjection() {
    final List<ModuleDescriptor> modules = collectProjectAModules();
    final AuthStore authStore =
        World.container.registry.resolve<AuthStore>('auth_store');

    final List<DiscoveredModule> discovered = modules
        .map(
          (ModuleDescriptor module) => DiscoveredModule(
            id: module.id,
            access: module.access,
          ),
        )
        .toList(growable: false);

    final Set<String> declaredIds = modules
        .map((ModuleDescriptor module) => module.id)
        .toSet();

    final List<String> visibleIds = resolveVisibleModuleIds(
      discovered: discovered,
      declaredModuleIds: declaredIds,
      isAuthenticated: authStore.isLoggedIn,
    );

    World.container
        .registry
        .resolve<ModuleStore>('module_store')
        .setModules(visibleIds);

    final Set<String> visibleSet = visibleIds.toSet();
    _installVisibleModules(modules, visibleSet);

    final ModuleRegisterFacade register = ModuleRegisterFacade(
      registry: World.container.registry,
    );
    final NavProjectionResult navProjection = register.resolveNavProjection();
    final List<String> orderedIds = navProjection.sidebar
        .map((NavProjectionEntry entry) => entry.path)
        .where((String path) => visibleSet.contains(path))
        .toList(growable: false);

    final Map<String, ModuleDescriptor> moduleMap = <String, ModuleDescriptor>{
      for (final ModuleDescriptor module in modules) module.id: module,
    };

    final List<ProjectPageProjection> ordered = <ProjectPageProjection>[];
    for (final String id in orderedIds) {
      final ModuleDescriptor? module = moduleMap[id];
      if (module == null) {
        continue;
      }
      ordered.add(
        ProjectPageProjection(
          id: module.id,
          label: module.label,
          page: module.pageBuilder(),
        ),
      );
    }

    if (ordered.isNotEmpty) {
      return List<ProjectPageProjection>.unmodifiable(ordered);
    }

    return modules
        .where((ModuleDescriptor module) => visibleSet.contains(module.id))
        .map(
          (ModuleDescriptor module) => ProjectPageProjection(
            id: module.id,
            label: module.label,
            page: module.pageBuilder(),
          ),
        )
        .toList(growable: false);
  }
}

class ModuleRegisterFacade {
  ModuleRegisterFacade({required this.registry});

  static const String _moduleRouteBucketKey = 'module_routes_bucket';
  static const String _moduleUiSlotBucketKey = 'module_ui_slot_bucket';

  final ServiceRegistry registry;

  void _validateAccess(ModuleRouteDescriptor route) {
    final bool isPublic = route.access.public;
    final bool isAuth = route.access.auth;

    if (isPublic && !isAuth) {
      throw StateError(
        '[RouteAccess] invalid route "${route.path}": public=true requires auth=true.',
      );
    }
  }

  void store(String key, ModuleStoreFactory factory) {
    if (registry.keys().contains(key)) {
      return;
    }
    registry.register(key, factory());
  }

  void routes(List<ModuleRouteDescriptor> routes) {
    if (routes.isEmpty) {
      return;
    }

    final List<ModuleRouteDescriptor> bucket = _resolveOrCreateRouteBucket();
    for (final ModuleRouteDescriptor route in routes) {
      _validateAccess(route);
      if (!route.access.public && !route.access.auth) {
        continue;
      }
      bucket.add(route);
    }
  }

  void uiSlot(ModuleUiSlotDescriptor descriptor) {
    final List<ModuleUiSlotDescriptor> bucket = _resolveOrCreateUiSlotBucket();
    bucket.add(descriptor);
  }

  NavProjectionResult resolveNavProjection() {
    final List<ModuleRouteDescriptor> routes =
        _resolveOrCreateRouteBucket(growOnMissing: false);
    final List<NavProjectionEntry> entries = routes
        .map((ModuleRouteDescriptor route) => route.toNavProjectionEntry())
        .toList(growable: false);

    final NavProjectionService navService =
        registry.resolve<NavProjectionService>('nav_projection_service');
    return navService.resolve(entries);
  }

  List<ModuleRouteDescriptor> _resolveOrCreateRouteBucket({
    bool growOnMissing = true,
  }) {
    if (!registry.keys().contains(_moduleRouteBucketKey)) {
      if (!growOnMissing) {
        return <ModuleRouteDescriptor>[];
      }
      final List<ModuleRouteDescriptor> bucket = <ModuleRouteDescriptor>[];
      registry.register(_moduleRouteBucketKey, bucket);
      return bucket;
    }
    return registry.resolve<List<ModuleRouteDescriptor>>(_moduleRouteBucketKey);
  }

  List<ModuleUiSlotDescriptor> _resolveOrCreateUiSlotBucket() {
    if (!registry.keys().contains(_moduleUiSlotBucketKey)) {
      final List<ModuleUiSlotDescriptor> bucket = <ModuleUiSlotDescriptor>[];
      registry.register(_moduleUiSlotBucketKey, bucket);
      return bucket;
    }
    return registry.resolve<List<ModuleUiSlotDescriptor>>(
      _moduleUiSlotBucketKey,
    );
  }
}
