// File: lib/core/utils/logger.dart

class Logger {
  void info(String message) {
    // ignore: avoid_print
    print('[INFO] $message');
  }

  void error(String message) {
    // ignore: avoid_print
    print('[ERROR] $message');
  }
}
