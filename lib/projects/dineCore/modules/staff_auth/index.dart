// File: lib/projects/dineCore/modules/staff_auth/index.dart

import '../../../../core/index.dart';
import '../dine_core_placeholder_page.dart';
import '../module_descriptor.dart';

class StaffAuthModule {
  const StaffAuthModule();

  String get id => 'staff_auth';
  String get label => '員工登入';

  ModuleDescriptor get descriptor => ModuleDescriptor(
    id: id,
    label: label,
    pageBuilder: () => const DineCorePlaceholderPage(
      title: '員工登入',
      description: '商家端登入、session 與角色資訊的單一入口。',
    ),
    setup: ModuleSetup(
      routes: <ModuleRouteDescriptor>[
        ModuleRouteDescriptor(
          path: id,
          label: label,
          builder: (_) => const DineCorePlaceholderPage(
            title: '員工登入',
            description: '商家端登入、session 與角色資訊的單一入口。',
          ),
          order: 110,
          access: const ModuleAccess(public: true, auth: true),
        ),
      ],
    ),
  );
}
