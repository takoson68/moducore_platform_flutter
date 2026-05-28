// File: lib/projects/dineCore/modules/counter/index.dart

import '../../../../core/index.dart';
import '../dine_core_placeholder_page.dart';
import '../module_descriptor.dart';

class CounterModule {
  const CounterModule();

  String get id => 'counter';
  String get label => '櫃台';

  ModuleDescriptor get descriptor => ModuleDescriptor(
    id: id,
    label: label,
    pageBuilder: () => const DineCorePlaceholderPage(
      title: '櫃台',
      description: '櫃台訂單列表、明細、付款與取餐狀態管理。',
    ),
    setup: ModuleSetup(
      routes: <ModuleRouteDescriptor>[
        ModuleRouteDescriptor(
          path: id,
          label: label,
          builder: (_) => const DineCorePlaceholderPage(
            title: '櫃台',
            description: '櫃台訂單列表、明細、付款與取餐狀態管理。',
          ),
          order: 120,
          access: const ModuleAccess(public: true, auth: true),
        ),
      ],
    ),
  );
}
