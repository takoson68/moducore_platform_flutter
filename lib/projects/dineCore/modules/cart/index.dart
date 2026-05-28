// File: lib/projects/dineCore/modules/cart/index.dart

import '../../../../core/index.dart';
import '../module_descriptor.dart';
import 'cart_page.dart';

class CartModule {
  const CartModule();

  String get id => 'cart';
  String get label => '購物車';

  ModuleDescriptor get descriptor => ModuleDescriptor(
    id: id,
    label: label,
    pageBuilder: () => const CartPage(),
    setup: ModuleSetup(
      routes: <ModuleRouteDescriptor>[
        ModuleRouteDescriptor(
          path: id,
          label: label,
          builder: (_) => const CartPage(),
          order: 30,
          access: const ModuleAccess(public: true, auth: true),
        ),
      ],
    ),
  );
}
