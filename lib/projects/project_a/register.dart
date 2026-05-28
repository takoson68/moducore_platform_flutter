// File: lib/projects/project_a/register.dart

import '../../core/index.dart';
import '../project_assembly.dart';
import 'modules/index.dart';

class ProjectARegister {
  const ProjectARegister();

  List<ProjectPageProjection> activate(AppContainer container) {
    return const ProjectModuleAssembly(
      collectModules: collectProjectAModules,
    ).activate(container);
  }
}
