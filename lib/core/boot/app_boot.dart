// File: lib/core/boot/app_boot.dart
import '../utils/logger.dart';
import 'boot.dart';

class AppBoot {
  Future<BootResult> start() async {
    final BootResult result = await boot();
    final Logger logger = result.container.registry.resolve<Logger>('logger');
    logger.info('App boot completed.');
    return result;
  }
}
