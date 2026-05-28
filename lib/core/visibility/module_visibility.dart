// File: lib/core/visibility/module_visibility.dart

class ModuleAccess {
  const ModuleAccess({required this.public, required this.auth});

  final bool public;
  final bool auth;
}

class DiscoveredModule {
  const DiscoveredModule({required this.id, required this.access});

  final String id;
  final ModuleAccess access;
}

List<String> resolveVisibleModuleIds({
  required List<DiscoveredModule> discovered,
  Set<String>? declaredModuleIds,
  required bool isAuthenticated,
}) {
  final List<String> visible = <String>[];

  for (final DiscoveredModule module in discovered) {
    if (module.id.isEmpty) {
      continue;
    }

    if (declaredModuleIds != null && !declaredModuleIds.contains(module.id)) {
      continue;
    }

    if (module.access.public) {
      visible.add(module.id);
      continue;
    }

    if (module.access.auth && isAuthenticated) {
      visible.add(module.id);
    }
  }

  return visible;
}
