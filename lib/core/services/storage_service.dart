// File: lib/core/services/storage_service.dart
class StorageService {
  final Map<String, Object?> _memory = <String, Object?>{};

  Object? get(String key) {
    return _memory[key];
  }

  void set(String key, Object? value) {
    _memory[key] = value;
  }

  bool contains(String key) {
    return _memory.containsKey(key);
  }

  void remove(String key) {
    _memory.remove(key);
  }

  void clear() {
    _memory.clear();
  }

  Map<String, Object?> snapshot() {
    return Map<String, Object?>.unmodifiable(_memory);
  }
}
