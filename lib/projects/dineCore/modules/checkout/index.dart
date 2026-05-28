// File: lib/projects/dineCore/modules/checkout/index.dart

import '../../../../core/index.dart';
import '../module_descriptor.dart';
import 'checkout_page.dart';

class CheckoutModule {
  const CheckoutModule();

  String get id => 'checkout';
  String get label => '確認訂單';

  ModuleDescriptor get descriptor => ModuleDescriptor(
    id: id,
    label: label,
    pageBuilder: () => const CheckoutPage(),
    setup: ModuleSetup(
      routes: <ModuleRouteDescriptor>[
        ModuleRouteDescriptor(
          path: id,
          label: label,
          builder: (_) => const CheckoutPage(),
          order: 40,
          access: const ModuleAccess(public: true, auth: true),
        ),
      ],
    ),
  );
}
