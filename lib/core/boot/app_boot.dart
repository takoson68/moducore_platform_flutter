// File: lib/core/boot/app_boot.dart

import '../stores/app_store.dart';
import '../stores/lifecycle_store.dart';
import '../utils/logger.dart';
import 'boot.dart';

class AppBoot {
  Future<BootResult> start({required String projectId}) async {
    final BootResult result = await boot(projectId: projectId);
    final Logger logger = result.container.registry.resolve<Logger>('logger');
    final AppStore appStore = result.container.registry.resolve<AppStore>(
      'app_store',
    );
    final LifecycleStore lifecycleStore = result.container.registry
        .resolve<LifecycleStore>('lifecycle_store');

    lifecycleStore.setPhase(LifecyclePhase.activating);
    appStore.markBootCompleted();
    lifecycleStore.setPhase(LifecyclePhase.running);

    logger.info('App boot completed.');
    return result;
  }
}
