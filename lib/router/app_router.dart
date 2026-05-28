// File: lib/router/app_router.dart

import 'package:flutter/widgets.dart';

import '../core/index.dart';
import '../projects/module_setup.dart';
import 'route_guard.dart';

class AppRouter {
  const AppRouter({required this.registry, this.guard = const RouteGuard()});

  final ServiceRegistry registry;
  final RouteGuard guard;

  Map<String, WidgetBuilder> buildRoutes() {
    if (!registry.has(ModuleRegisterFacade.moduleRouteBucketKey)) {
      return <String, WidgetBuilder>{};
    }

    final AuthStore authStore = registry.resolve<AuthStore>('auth_store');
    final List<ModuleRouteDescriptor> routeDeclarations = registry
        .resolve<List<ModuleRouteDescriptor>>(
          ModuleRegisterFacade.moduleRouteBucketKey,
        );
    final Map<String, WidgetBuilder> routes = <String, WidgetBuilder>{};

    for (final ModuleRouteDescriptor declaration in routeDeclarations) {
      final String path = _normalizePath(declaration.path);
      if (!guard.canAccess(declaration: declaration, authStore: authStore)) {
        continue;
      }
      routes[path] = declaration.builder;
    }

    return Map<String, WidgetBuilder>.unmodifiable(routes);
  }

  String _normalizePath(String path) {
    final String trimmed = path.trim();
    if (trimmed.isEmpty || trimmed == '/') {
      return '/';
    }
    return trimmed.startsWith('/') ? trimmed : '/$trimmed';
  }
}
