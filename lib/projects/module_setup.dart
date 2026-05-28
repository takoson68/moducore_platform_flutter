// File: lib/projects/module_setup.dart

import 'package:flutter/widgets.dart';

import '../core/index.dart';

typedef ModulePageBuilder = Widget Function();
typedef ModuleStoreFactory = Object Function();

class ModuleRouteDescriptor {
  const ModuleRouteDescriptor({
    required this.path,
    required this.label,
    required this.access,
    required this.builder,
    this.area = 'sidebar',
    this.order = 0,
    this.parent,
    this.link = true,
  });

  final String path;
  final String label;
  final ModuleAccess access;
  final WidgetBuilder builder;
  final String area;
  final int order;
  final String? parent;
  final bool link;

  NavProjectionEntry toNavProjectionEntry() {
    return NavProjectionEntry(
      path: path,
      label: label,
      area: area,
      order: order,
      parent: parent,
      link: link,
    );
  }
}

class ModuleUiSlotDescriptor {
  const ModuleUiSlotDescriptor({
    required this.slot,
    required this.widgetBuilder,
  });

  final String slot;
  final WidgetBuilder widgetBuilder;
}

class ModuleSetup {
  const ModuleSetup({
    this.stores = const <String, ModuleStoreFactory>{},
    this.routes = const <ModuleRouteDescriptor>[],
    this.uiSlots = const <ModuleUiSlotDescriptor>[],
  });

  final Map<String, ModuleStoreFactory> stores;
  final List<ModuleRouteDescriptor> routes;
  final List<ModuleUiSlotDescriptor> uiSlots;
}

class ModuleDescriptor {
  const ModuleDescriptor({
    required this.id,
    required this.label,
    required this.pageBuilder,
    this.access = const ModuleAccess(public: true, auth: true),
    this.setup = const ModuleSetup(),
  });

  final String id;
  final String label;
  final ModulePageBuilder pageBuilder;
  final ModuleAccess access;
  final ModuleSetup setup;
}

class ModuleRegisterFacade {
  ModuleRegisterFacade({required this.registry});

  static const String moduleRouteBucketKey = 'module_routes_bucket';
  static const String moduleUiSlotBucketKey = 'module_ui_slot_bucket';

  final ServiceRegistry registry;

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

    final List<ModuleRouteDescriptor> bucket = resolveOrCreateRouteBucket();
    for (final ModuleRouteDescriptor route in routes) {
      _validateAccess(route);
      if (!route.access.public && !route.access.auth) {
        continue;
      }
      bucket.add(route);
    }
  }

  void uiSlot(ModuleUiSlotDescriptor descriptor) {
    final List<ModuleUiSlotDescriptor> bucket = resolveOrCreateUiSlotBucket();
    bucket.add(descriptor);
  }

  NavProjectionResult resolveNavProjection() {
    final List<ModuleRouteDescriptor> routes = resolveOrCreateRouteBucket(
      growOnMissing: false,
    );
    final List<NavProjectionEntry> entries = routes
        .map((ModuleRouteDescriptor route) => route.toNavProjectionEntry())
        .toList(growable: false);

    final NavProjectionService navService = registry
        .resolve<NavProjectionService>('nav_projection_service');
    return navService.resolve(entries);
  }

  List<ModuleRouteDescriptor> resolveOrCreateRouteBucket({
    bool growOnMissing = true,
  }) {
    if (!registry.keys().contains(moduleRouteBucketKey)) {
      if (!growOnMissing) {
        return <ModuleRouteDescriptor>[];
      }
      final List<ModuleRouteDescriptor> bucket = <ModuleRouteDescriptor>[];
      registry.register(moduleRouteBucketKey, bucket);
      return bucket;
    }
    return registry.resolve<List<ModuleRouteDescriptor>>(moduleRouteBucketKey);
  }

  List<ModuleUiSlotDescriptor> resolveOrCreateUiSlotBucket() {
    if (!registry.keys().contains(moduleUiSlotBucketKey)) {
      final List<ModuleUiSlotDescriptor> bucket = <ModuleUiSlotDescriptor>[];
      registry.register(moduleUiSlotBucketKey, bucket);
      return bucket;
    }
    return registry.resolve<List<ModuleUiSlotDescriptor>>(
      moduleUiSlotBucketKey,
    );
  }

  void _validateAccess(ModuleRouteDescriptor route) {
    final bool isPublic = route.access.public;
    final bool isAuth = route.access.auth;

    if (isPublic && !isAuth) {
      throw StateError(
        '[RouteAccess] invalid route "${route.path}": public=true requires auth=true.',
      );
    }
  }
}
