// File: lib/core/stores/module_store.dart

class ModuleStore {
  List<String> _activeModuleIds = <String>[];

  List<String> get activeModuleIds =>
      List<String>.unmodifiable(_activeModuleIds);

  void setModules(List<String> moduleIds) {
    _activeModuleIds = List<String>.from(moduleIds, growable: false);
  }

  void clearAll() {
    _activeModuleIds = <String>[];
  }
}
