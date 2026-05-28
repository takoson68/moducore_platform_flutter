// File: lib/projects/dineCore/modules/order_tracker/index.dart

import '../../../../core/index.dart';
import '../module_descriptor.dart';
import 'order_tracker_page.dart';

class OrderTrackerModule {
  const OrderTrackerModule();

  String get id => 'order_tracker';
  String get label => '訂單追蹤';

  ModuleDescriptor get descriptor => ModuleDescriptor(
    id: id,
    label: label,
    pageBuilder: () => const OrderTrackerPage(),
    setup: ModuleSetup(
      routes: <ModuleRouteDescriptor>[
        ModuleRouteDescriptor(
          path: id,
          label: label,
          builder: (_) => const OrderTrackerPage(),
          order: 50,
          access: const ModuleAccess(public: true, auth: true),
        ),
      ],
    ),
  );
}
