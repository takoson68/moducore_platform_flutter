abstract interface class AuthContract {
  bool get isLoggedIn;

  void login();

  void logout();

  void resetUserContext();
}
