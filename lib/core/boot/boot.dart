// File: lib/core/boot/boot.dart
import '../../project_build_config.dart';
import '../container/container.dart';
import '../stores/lifecycle_store.dart';

class BootResult {
  BootResult({required this.container});

  final AppContainer container;
}

Future<BootResult> boot() async {
  final AppContainer container =
      AppContainer.buildDefault(projectId: kProjectId);
  final LifecycleStore lifecycleStore =
      container.registry.resolve<LifecycleStore>('lifecycle_store');
  lifecycleStore.setPhase(LifecyclePhase.booting);
  return BootResult(container: container);
}
