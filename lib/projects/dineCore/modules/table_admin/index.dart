// File: lib/projects/dineCore/modules/table_admin/index.dart

import '../../../../core/index.dart';
import '../dine_core_placeholder_page.dart';
import '../module_descriptor.dart';

class TableAdminModule {
  const TableAdminModule();

  String get id => 'table_admin';
  String get label => '桌位管理';

  ModuleDescriptor get descriptor => ModuleDescriptor(
    id: id,
    label: label,
    pageBuilder: () => const DineCorePlaceholderPage(
      title: '桌位管理',
      description: '管理桌號、入口連結、QR、接單控制與排序。',
    ),
    setup: ModuleSetup(
      routes: <ModuleRouteDescriptor>[
        ModuleRouteDescriptor(
          path: id,
          label: label,
          builder: (_) => const DineCorePlaceholderPage(
            title: '桌位管理',
            description: '管理桌號、入口連結、QR、接單控制與排序。',
          ),
          order: 180,
          access: const ModuleAccess(public: true, auth: true),
        ),
      ],
    ),
  );
}
