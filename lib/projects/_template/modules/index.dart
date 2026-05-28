// File: lib/projects/_template/modules/index.dart

import 'module_descriptor.dart';
import 'home/index.dart';
import 'settings/index.dart';

const HomeModule _homeModule = HomeModule();
const SettingsModule _settingsModule = SettingsModule();

List<ModuleDescriptor> collectProjectModules() {
  return <ModuleDescriptor>[_homeModule.descriptor, _settingsModule.descriptor];
}
