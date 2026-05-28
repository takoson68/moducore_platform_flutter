// File: lib/projects/dineCore/modules/menu/index.dart

import '../../../../core/index.dart';
import '../module_descriptor.dart';
import 'menu_page.dart';

class MenuModule {
  const MenuModule();

  String get id => 'menu';
  String get label => '菜單';

  ModuleDescriptor get descriptor => ModuleDescriptor(
    id: id,
    label: label,
    pageBuilder: () => const MenuPage(),
    setup: ModuleSetup(
      routes: <ModuleRouteDescriptor>[
        ModuleRouteDescriptor(
          path: id,
          label: label,
          builder: (_) => const MenuPage(),
          order: 20,
          access: const ModuleAccess(public: true, auth: true),
        ),
      ],
    ),
  );
}
