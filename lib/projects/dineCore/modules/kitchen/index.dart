// File: lib/projects/dineCore/modules/kitchen/index.dart

import '../../../../core/index.dart';
import '../dine_core_placeholder_page.dart';
import '../module_descriptor.dart';

class KitchenModule {
  const KitchenModule();

  String get id => 'kitchen';
  String get label => '廚房';

  ModuleDescriptor get descriptor => ModuleDescriptor(
    id: id,
    label: label,
    pageBuilder: () => const DineCorePlaceholderPage(
      title: '廚房',
      description: '以批次卡片為單位顯示待製作訂單與製作狀態。',
    ),
    setup: ModuleSetup(
      routes: <ModuleRouteDescriptor>[
        ModuleRouteDescriptor(
          path: id,
          label: label,
          builder: (_) => const DineCorePlaceholderPage(
            title: '廚房',
            description: '以批次卡片為單位顯示待製作訂單與製作狀態。',
          ),
          order: 130,
          access: const ModuleAccess(public: true, auth: true),
        ),
      ],
    ),
  );
}
