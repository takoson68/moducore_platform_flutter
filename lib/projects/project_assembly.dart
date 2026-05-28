// File: lib/projects/project_assembly.dart

import 'package:flutter/widgets.dart';

import '../core/index.dart';
import 'module_setup.dart';

typedef ProjectModuleCollector = List<ModuleDescriptor> Function();

class ProjectPageProjection {
  const ProjectPageProjection({
    required this.id,
    required this.label,
    required this.page,
  });

  final String id;
  final String label;
  final Widget page;
}

class ProjectModuleAssembly {
  const ProjectModuleAssembly({required this.collectModules});

  final ProjectModuleCollector collectModules;

  List<ProjectPageProjection> activate(AppContainer container) {
    final List<ModuleDescriptor> modules = collectModules();
    final AuthContract auth = container.registry.resolve<AuthContract>(
      'auth_contract',
    );

    final List<DiscoveredModule> discovered = modules
        .map(
          (ModuleDescriptor module) =>
              DiscoveredModule(id: module.id, access: module.access),
        )
        .toList(growable: false);

    final Set<String> declaredIds = modules
        .map((ModuleDescriptor module) => module.id)
        .toSet();

    final List<String> visibleIds = resolveVisibleModuleIds(
      discovered: discovered,
      declaredModuleIds: declaredIds,
      isAuthenticated: auth.isLoggedIn,
    );

    container.registry
        .resolve<ModuleStore>('module_store')
        .setModules(visibleIds);

    final Set<String> visibleSet = visibleIds.toSet();
    _installVisibleModules(container, modules, visibleSet);

    final ModuleRegisterFacade register = ModuleRegisterFacade(
      registry: container.registry,
    );
    final NavProjectionResult navProjection = register.resolveNavProjection();
    final List<String> orderedIds = navProjection.sidebar
        .map((NavProjectionEntry entry) => entry.path)
        .where((String path) => visibleSet.contains(path))
        .toList(growable: false);

    final Map<String, ModuleDescriptor> moduleMap = <String, ModuleDescriptor>{
      for (final ModuleDescriptor module in modules) module.id: module,
    };

    final List<ProjectPageProjection> ordered = <ProjectPageProjection>[];
    for (final String id in orderedIds) {
      final ModuleDescriptor? module = moduleMap[id];
      if (module == null) {
        continue;
      }
      ordered.add(
        ProjectPageProjection(
          id: module.id,
          label: module.label,
          page: module.pageBuilder(),
        ),
      );
    }

    if (ordered.isNotEmpty) {
      return List<ProjectPageProjection>.unmodifiable(ordered);
    }

    return modules
        .where((ModuleDescriptor module) => visibleSet.contains(module.id))
        .map(
          (ModuleDescriptor module) => ProjectPageProjection(
            id: module.id,
            label: module.label,
            page: module.pageBuilder(),
          ),
        )
        .toList(growable: false);
  }

  void _installVisibleModules(
    AppContainer container,
    List<ModuleDescriptor> modules,
    Set<String> visibleSet,
  ) {
    final ModuleRegisterFacade register = ModuleRegisterFacade(
      registry: container.registry,
    );

    for (final ModuleDescriptor module in modules) {
      if (!visibleSet.contains(module.id)) {
        continue;
      }

      for (final MapEntry<String, ModuleStoreFactory> entry
          in module.setup.stores.entries) {
        register.store(entry.key, entry.value);
      }

      register.routes(module.setup.routes);

      for (final ModuleUiSlotDescriptor slot in module.setup.uiSlots) {
        register.uiSlot(slot);
      }
    }
  }
}
