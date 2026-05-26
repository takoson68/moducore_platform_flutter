// File: lib/core/stores/auth_store.dart
class AuthStore {
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  void login() {
    _isLoggedIn = true;
  }

  void logout() {
    _isLoggedIn = false;
  }

  void resetUserContext() {
    _isLoggedIn = false;
  }
}
