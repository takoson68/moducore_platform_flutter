import 'core/boot/app_boot.dart';
import 'core/container/container.dart';

class World {
  World._();

  static late final AppContainer container;

  static Future<void> boot() async {
    final AppBoot appBoot = AppBoot();
    final result = await appBoot.start();
    container = result.container;
  }
}
