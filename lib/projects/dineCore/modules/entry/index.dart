// File: lib/projects/dineCore/modules/entry/index.dart

import '../../../../core/index.dart';
import '../module_descriptor.dart';
import 'entry_page.dart';

class EntryModule {
  const EntryModule();

  String get id => 'entry';
  String get label => '入桌';

  ModuleDescriptor get descriptor => ModuleDescriptor(
    id: id,
    label: label,
    pageBuilder: () => const EntryPage(),
    setup: ModuleSetup(
      routes: <ModuleRouteDescriptor>[
        ModuleRouteDescriptor(
          path: id,
          label: label,
          builder: (_) => const EntryPage(),
          order: 10,
          access: const ModuleAccess(public: true, auth: true),
        ),
      ],
    ),
  );
}
