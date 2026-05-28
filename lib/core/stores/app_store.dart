// File: lib/core/stores/app_store.dart

class AppStore {
  bool isBootCompleted = false;

  void markBootCompleted() {
    isBootCompleted = true;
  }

  void reset() {
    isBootCompleted = false;
  }
}
