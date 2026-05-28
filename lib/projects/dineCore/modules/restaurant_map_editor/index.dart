// File: lib/projects/dineCore/modules/restaurant_map_editor/index.dart

import '../../../../core/index.dart';
import '../dine_core_placeholder_page.dart';
import '../module_descriptor.dart';

class RestaurantMapEditorModule {
  const RestaurantMapEditorModule();

  String get id => 'restaurant_map_editor';
  String get label => '餐廳地圖';

  ModuleDescriptor get descriptor => ModuleDescriptor(
    id: id,
    label: label,
    pageBuilder: () => const DineCorePlaceholderPage(
      title: '餐廳地圖',
      description: '餐廳地圖、桌位與物件編輯器的 Flutter 移植入口。',
    ),
    setup: ModuleSetup(
      routes: <ModuleRouteDescriptor>[
        ModuleRouteDescriptor(
          path: id,
          label: label,
          builder: (_) => const DineCorePlaceholderPage(
            title: '餐廳地圖',
            description: '餐廳地圖、桌位與物件編輯器的 Flutter 移植入口。',
          ),
          order: 190,
          access: const ModuleAccess(public: true, auth: true),
        ),
      ],
    ),
  );
}
