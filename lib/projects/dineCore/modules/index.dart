// File: lib/projects/dineCore/modules/index.dart

import 'audit_close/index.dart';
import 'cart/index.dart';
import 'checkout/index.dart';
import 'counter/index.dart';
import 'dashboard/index.dart';
import 'entry/index.dart';
import 'kitchen/index.dart';
import 'menu/index.dart';
import 'menu_admin/index.dart';
import 'module_descriptor.dart';
import 'order_tracker/index.dart';
import 'reports/index.dart';
import 'restaurant_map_editor/index.dart';
import 'staff_auth/index.dart';
import 'table_admin/index.dart';

const EntryModule _entryModule = EntryModule();
const MenuModule _menuModule = MenuModule();
const CartModule _cartModule = CartModule();
const CheckoutModule _checkoutModule = CheckoutModule();
const OrderTrackerModule _orderTrackerModule = OrderTrackerModule();
const StaffAuthModule _staffAuthModule = StaffAuthModule();
const CounterModule _counterModule = CounterModule();
const KitchenModule _kitchenModule = KitchenModule();
const DashboardModule _dashboardModule = DashboardModule();
const ReportsModule _reportsModule = ReportsModule();
const AuditCloseModule _auditCloseModule = AuditCloseModule();
const MenuAdminModule _menuAdminModule = MenuAdminModule();
const TableAdminModule _tableAdminModule = TableAdminModule();
const RestaurantMapEditorModule _restaurantMapEditorModule =
    RestaurantMapEditorModule();

List<ModuleDescriptor> collectProjectModules() {
  return <ModuleDescriptor>[
    _entryModule.descriptor,
    _menuModule.descriptor,
    _cartModule.descriptor,
    _checkoutModule.descriptor,
    _orderTrackerModule.descriptor,
    _staffAuthModule.descriptor,
    _counterModule.descriptor,
    _kitchenModule.descriptor,
    _dashboardModule.descriptor,
    _reportsModule.descriptor,
    _auditCloseModule.descriptor,
    _menuAdminModule.descriptor,
    _tableAdminModule.descriptor,
    _restaurantMapEditorModule.descriptor,
  ];
}
