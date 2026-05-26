// File: lib/projects/project_a/modules/home/index.dart
import '../../../../core/index.dart';
import 'pages/index.dart';
import '../module_descriptor.dart';

class HomeModule {
  const HomeModule();

  String get id => 'home';
  String get label => 'Home';

  ModuleDescriptor get descriptor => ModuleDescriptor(
        id: id,
        label: label,
        pageBuilder: () => const HomePage(),
        setup: ModuleSetup(
          routes: <ModuleRouteDescriptor>[
            ModuleRouteDescriptor(
              path: id,
              label: label,
              area: 'sidebar',
              order: 10,
              access: const ModuleAccess(public: true, auth: true),
            ),
          ],
        ),
      );
}
