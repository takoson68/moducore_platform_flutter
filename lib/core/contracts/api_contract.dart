abstract interface class ApiContract {
  Future<Map<String, Object?>> get(String path);
}
