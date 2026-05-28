import '../../core/index.dart';
import '../project_assembly.dart';
import 'modules/index.dart';

class ProjectBRegister {
  const ProjectBRegister();

  List<ProjectPageProjection> activate(AppContainer container) {
    return const ProjectModuleAssembly(
      collectModules: collectProjectBModules,
    ).activate(container);
  }
}
