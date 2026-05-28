import 'home/index.dart';
import 'module_descriptor.dart';

const HomeModule _homeModule = HomeModule();

List<ModuleDescriptor> collectProjectBModules() {
  return <ModuleDescriptor>[_homeModule.descriptor];
}
