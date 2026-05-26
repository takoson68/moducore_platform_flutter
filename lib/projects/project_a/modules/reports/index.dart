// File: lib/projects/project_a/modules/reports/index.dart
import '../../../../core/index.dart';
import '../module_descriptor.dart';
import 'pages/index.dart';

class ReportsModule {
  const ReportsModule();

  String get id => 'reports';
  String get label => 'Reports';

  ModuleDescriptor get descriptor => ModuleDescriptor(
        id: id,
        label: label,
        pageBuilder: () => const ReportsPage(),
        setup: ModuleSetup(
          routes: <ModuleRouteDescriptor>[
            ModuleRouteDescriptor(
              path: id,
              label: label,
              area: 'sidebar',
              order: 30,
              access: const ModuleAccess(public: true, auth: true),
            ),
          ],
        ),
      );
}
