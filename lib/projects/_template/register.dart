// File: lib/projects/_template/register.dart

import '../../core/index.dart';
import '../project_assembly.dart';
import 'modules/index.dart';

class ProjectRegister {
  const ProjectRegister();

  List<ProjectPageProjection> activate(AppContainer container) {
    return const ProjectModuleAssembly(
      collectModules: collectProjectModules,
    ).activate(container);
  }
}
