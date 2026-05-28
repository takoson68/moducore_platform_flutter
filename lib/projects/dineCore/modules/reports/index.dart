// File: lib/projects/dineCore/modules/reports/index.dart

import '../../../../core/index.dart';
import '../dine_core_placeholder_page.dart';
import '../module_descriptor.dart';

class ReportsModule {
  const ReportsModule();

  String get id => 'reports';
  String get label => '營運報表';

  ModuleDescriptor get descriptor => ModuleDescriptor(
    id: id,
    label: label,
    pageBuilder: () => const DineCorePlaceholderPage(
      title: '營運報表',
      description: '查詢訂單、付款分布、品項排行與匯出資料。',
    ),
    setup: ModuleSetup(
      routes: <ModuleRouteDescriptor>[
        ModuleRouteDescriptor(
          path: id,
          label: label,
          builder: (_) => const DineCorePlaceholderPage(
            title: '營運報表',
            description: '查詢訂單、付款分布、品項排行與匯出資料。',
          ),
          order: 150,
          access: const ModuleAccess(public: true, auth: true),
        ),
      ],
    ),
  );
}
