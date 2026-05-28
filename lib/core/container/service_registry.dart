// File: lib/core/container/service_registry.dart

class ServiceRegistry {
  final Map<String, Object> _services = <String, Object>{};

  void register(String key, Object service) {
    if (_services.containsKey(key)) {
      throw StateError('Service "$key" already registered.');
    }
    _services[key] = service;
  }

  T resolve<T extends Object>(String key) {
    final Object? value = _services[key];
    if (value is! T) {
      throw StateError('Service "$key" missing or invalid type.');
    }
    return value;
  }

  bool has(String key) {
    return _services.containsKey(key);
  }

  List<String> keys() {
    return _services.keys.toList(growable: false);
  }

  void clear() {
    _services.clear();
  }
}
