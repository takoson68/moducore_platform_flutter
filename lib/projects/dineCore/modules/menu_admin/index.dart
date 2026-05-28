// File: lib/projects/dineCore/modules/menu_admin/index.dart

import '../../../../core/index.dart';
import '../dine_core_placeholder_page.dart';
import '../module_descriptor.dart';

class MenuAdminModule {
  const MenuAdminModule();

  String get id => 'menu_admin';
  String get label => '商品管理';

  ModuleDescriptor get descriptor => ModuleDescriptor(
    id: id,
    label: label,
    pageBuilder: () => const DineCorePlaceholderPage(
      title: '商品管理',
      description: '管理商品、圖片、價格、上下架、售完與客製規則。',
    ),
    setup: ModuleSetup(
      routes: <ModuleRouteDescriptor>[
        ModuleRouteDescriptor(
          path: id,
          label: label,
          builder: (_) => const DineCorePlaceholderPage(
            title: '商品管理',
            description: '管理商品、圖片、價格、上下架、售完與客製規則。',
          ),
          order: 170,
          access: const ModuleAccess(public: true, auth: true),
        ),
      ],
    ),
  );
}
