// File: lib/core/contracts/storage_contract.dart

abstract interface class StorageContract {
  Object? get(String key);

  void set(String key, Object? value);

  bool contains(String key);

  void remove(String key);

  void clear();
}
