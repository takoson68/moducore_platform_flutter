// File: lib/core/stores/lifecycle_store.dart

enum LifecyclePhase {
  booting,
  activating,
  running,
  background,
  resumed,
  terminating,
}

class LifecycleStore {
  LifecyclePhase _phase = LifecyclePhase.booting;

  LifecyclePhase get phase => _phase;

  void setPhase(LifecyclePhase phase) {
    _phase = phase;
  }

  void reset() {
    _phase = LifecyclePhase.booting;
  }
}
