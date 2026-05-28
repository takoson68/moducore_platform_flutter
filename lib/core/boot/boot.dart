// File: lib/core/boot/boot.dart

import '../container/container.dart';
import '../stores/lifecycle_store.dart';

class BootResult {
  BootResult({required this.container});

  final AppContainer container;
}

Future<BootResult> boot({required String projectId}) async {
  final AppContainer container = AppContainer.buildDefault(
    projectId: projectId,
  );
  final LifecycleStore lifecycleStore = container.registry
      .resolve<LifecycleStore>('lifecycle_store');
  lifecycleStore.setPhase(LifecyclePhase.booting);
  return BootResult(container: container);
}
