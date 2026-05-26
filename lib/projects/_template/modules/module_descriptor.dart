// File: lib/projects/_template/modules/module_descriptor.dart
import 'package:flutter/widgets.dart';

import '../../../core/index.dart';

typedef ModulePageBuilder = Widget Function();
typedef ModuleStoreFactory = Object Function();

class ModuleRouteDescriptor {
  const ModuleRouteDescriptor({
    required this.path,
    required this.access,
  });

  final String path;
  final ModuleAccess access;
}

class ModuleUiSlotDescriptor {
  const ModuleUiSlotDescriptor({
    required this.slot,
    required this.widgetBuilder,
  });

  final String slot;
  final WidgetBuilder widgetBuilder;
}

class ModuleSetup {
  const ModuleSetup({
    this.stores = const <String, ModuleStoreFactory>{},
    this.routes = const <ModuleRouteDescriptor>[],
    this.uiSlots = const <ModuleUiSlotDescriptor>[],
  });

  final Map<String, ModuleStoreFactory> stores;
  final List<ModuleRouteDescriptor> routes;
  final List<ModuleUiSlotDescriptor> uiSlots;
}

class ModuleDescriptor {
  const ModuleDescriptor({
    required this.id,
    required this.label,
    required this.pageBuilder,
    this.access = const ModuleAccess(public: true, auth: true),
    this.setup = const ModuleSetup(),
  });

  final String id;
  final String label;
  final ModulePageBuilder pageBuilder;
  final ModuleAccess access;
  final ModuleSetup setup;
}
