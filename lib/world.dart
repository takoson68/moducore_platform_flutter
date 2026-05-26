// File: lib/world.dart
import 'core/index.dart';

class World {
  World._();

  static late final AppContainer container;

  static Future<void> boot() async {
    final AppBoot appBoot = AppBoot();
    final result = await appBoot.start();
    container = result.container;
  }
}
