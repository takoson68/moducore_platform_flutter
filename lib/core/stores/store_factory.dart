import 'app_store.dart';
import 'auth_store.dart';

class StoreFactory {
  AuthStore createAuthStore() => AuthStore();

  AppStore createAppStore() => AppStore();
}
