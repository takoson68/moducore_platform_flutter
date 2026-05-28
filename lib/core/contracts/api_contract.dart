// File: lib/core/contracts/api_contract.dart

abstract interface class ApiContract {
  Future<Map<String, Object?>> get(String path);
}
