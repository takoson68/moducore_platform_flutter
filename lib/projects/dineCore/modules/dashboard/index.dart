// File: lib/projects/dineCore/modules/dashboard/index.dart

import '../../../../core/index.dart';
import '../dine_core_placeholder_page.dart';
import '../module_descriptor.dart';

class DashboardModule {
  const DashboardModule();

  String get id => 'dashboard';
  String get label => '營運總覽';

  ModuleDescriptor get descriptor => ModuleDescriptor(
    id: id,
    label: label,
    pageBuilder: () => const DineCorePlaceholderPage(
      title: '營運總覽',
      description: '店長與副店長查看今日營收、主單與批次流量。',
    ),
    setup: ModuleSetup(
      routes: <ModuleRouteDescriptor>[
        ModuleRouteDescriptor(
          path: id,
          label: label,
          builder: (_) => const DineCorePlaceholderPage(
            title: '營運總覽',
            description: '店長與副店長查看今日營收、主單與批次流量。',
          ),
          order: 140,
          access: const ModuleAccess(public: true, auth: true),
        ),
      ],
    ),
  );
}
