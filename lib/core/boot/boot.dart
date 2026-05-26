// File: lib/core/boot/boot.dart
import '../container/container.dart';

class BootResult {
  BootResult({required this.container});

  final AppContainer container;
}

Future<BootResult> boot() async {
  final AppContainer container = AppContainer.buildDefault();
  return BootResult(container: container);
}
