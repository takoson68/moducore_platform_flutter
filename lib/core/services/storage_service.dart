// File: lib/core/services/storage_service.dart

import '../contracts/index.dart';

class StorageService implements StorageContract {
  final Map<String, Object?> _memory = <String, Object?>{};

  @override
  Object? get(String key) {
    return _memory[key];
  }

  @override
  void set(String key, Object? value) {
    _memory[key] = value;
  }

  @override
  bool contains(String key) {
    return _memory.containsKey(key);
  }

  @override
  void remove(String key) {
    _memory.remove(key);
  }

  @override
  void clear() {
    _memory.clear();
  }

  Map<String, Object?> snapshot() {
    return Map<String, Object?>.unmodifiable(_memory);
  }
}
