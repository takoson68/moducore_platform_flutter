// File: lib/core/contracts/auth_contract.dart

abstract interface class AuthContract {
  bool get isLoggedIn;

  void login();

  void logout();

  void resetUserContext();
}
