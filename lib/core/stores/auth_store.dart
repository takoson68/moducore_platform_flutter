// File: lib/core/stores/auth_store.dart

import '../contracts/index.dart';

class AuthStore implements AuthContract {
  bool _isLoggedIn = false;

  @override
  bool get isLoggedIn => _isLoggedIn;

  @override
  void login() {
    _isLoggedIn = true;
  }

  @override
  void logout() {
    _isLoggedIn = false;
  }

  @override
  void resetUserContext() {
    _isLoggedIn = false;
  }
}
