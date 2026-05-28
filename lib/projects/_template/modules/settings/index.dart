// File: lib/projects/_template/modules/settings/index.dart

import '../../../../core/index.dart';
import 'pages/index.dart';
import '../module_descriptor.dart';

class SettingsModule {
  const SettingsModule();

  String get id => 'settings';
  String get label => 'Settings';

  ModuleDescriptor get descriptor => ModuleDescriptor(
    id: id,
    label: label,
    pageBuilder: () => const SettingsPage(),
    setup: ModuleSetup(
      routes: <ModuleRouteDescriptor>[
        ModuleRouteDescriptor(
          path: id,
          label: label,
          builder: (_) => const SettingsPage(),
          area: 'sidebar',
          order: 20,
          access: const ModuleAccess(public: true, auth: true),
        ),
      ],
    ),
  );
}
