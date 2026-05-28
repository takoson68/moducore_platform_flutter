// File: lib/core/stores/store_factory.dart

import 'app_store.dart';
import 'auth_store.dart';

class StoreFactory {
  AuthStore createAuthStore() => AuthStore();

  AppStore createAppStore() => AppStore();
}
