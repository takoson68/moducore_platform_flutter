// File: lib/projects/project_a/modules/index.dart

import 'module_descriptor.dart';
import 'home/index.dart';
import 'reports/index.dart';
import 'settings/index.dart';

const HomeModule _homeModule = HomeModule();
const SettingsModule _settingsModule = SettingsModule();
const ReportsModule _reportsModule = ReportsModule();

List<ModuleDescriptor> collectProjectAModules() {
  return <ModuleDescriptor>[
    _homeModule.descriptor,
    _settingsModule.descriptor,
    _reportsModule.descriptor,
  ];
}
