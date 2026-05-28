// File: lib/projects/dineCore/register.dart

import '../../core/index.dart';
import '../project_assembly.dart';
import 'modules/index.dart';
import 'services/index.dart';

class ProjectRegister {
  const ProjectRegister();

  List<ProjectPageProjection> activate(
    AppContainer container, {
    required DineCoreGuestOrderingFlow guestFlow,
  }) {
    if (!container.registry.has('dine_core_guest_flow')) {
      container.registry.register('dine_core_guest_flow', guestFlow);
    }

    return const ProjectModuleAssembly(
      collectModules: collectProjectModules,
    ).activate(container);
  }
}
