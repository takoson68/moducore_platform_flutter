// File: lib/router/route_guard.dart

import '../core/stores/auth_store.dart';
import '../core/visibility/index.dart';
import '../projects/module_setup.dart';

class RouteGuard {
  const RouteGuard();

  bool canAccess({
    required ModuleRouteDescriptor declaration,
    required AuthStore authStore,
  }) {
    final ModuleAccess access = declaration.access;
    if (access.public && access.auth) {
      return true;
    }
    if (!access.public && !access.auth) {
      return false;
    }
    return access.auth && authStore.isLoggedIn;
  }
}
