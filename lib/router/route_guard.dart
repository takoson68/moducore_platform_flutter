// File: lib/router/route_guard.dart
import '../core/stores/auth_store.dart';

class RouteGuard {
  bool canAccess({required String path, required AuthStore authStore}) {
    if (path == '/login') {
      return true;
    }
    return authStore.isLoggedIn;
  }
}
