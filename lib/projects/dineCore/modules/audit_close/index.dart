// File: lib/projects/dineCore/modules/audit_close/index.dart

import '../../../../core/index.dart';
import '../dine_core_placeholder_page.dart';
import '../module_descriptor.dart';

class AuditCloseModule {
  const AuditCloseModule();

  String get id => 'audit_close';
  String get label => '關帳稽核';

  ModuleDescriptor get descriptor => ModuleDescriptor(
    id: id,
    label: label,
    pageBuilder: () => const DineCorePlaceholderPage(
      title: '關帳稽核',
      description: '關帳、解鎖、稽核留痕與異常提示。',
    ),
    setup: ModuleSetup(
      routes: <ModuleRouteDescriptor>[
        ModuleRouteDescriptor(
          path: id,
          label: label,
          builder: (_) => const DineCorePlaceholderPage(
            title: '關帳稽核',
            description: '關帳、解鎖、稽核留痕與異常提示。',
          ),
          order: 160,
          access: const ModuleAccess(public: true, auth: true),
        ),
      ],
    ),
  );
}
