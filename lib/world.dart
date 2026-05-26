// File: lib/world.dart
import 'project_build_config.dart';
import 'core/index.dart';

class WorldContextSnapshot {
  const WorldContextSnapshot({
    required this.projectId,
    required this.lifecycle,
    required this.activeModules,
    required this.bootedAt,
  });

  final String projectId;
  final LifecyclePhase lifecycle;
  final List<String> activeModules;
  final DateTime bootedAt;

  WorldContextSnapshot copyWith({
    String? projectId,
    LifecyclePhase? lifecycle,
    List<String>? activeModules,
    DateTime? bootedAt,
  }) {
    return WorldContextSnapshot(
      projectId: projectId ?? this.projectId,
      lifecycle: lifecycle ?? this.lifecycle,
      activeModules: activeModules ?? this.activeModules,
      bootedAt: bootedAt ?? this.bootedAt,
    );
  }
}

class World {
  World._();

  static AppContainer? _container;
  static bool _started = false;
  static Future<void>? _booting;
  static WorldContextSnapshot? _context;

  static AppContainer get container {
    final AppContainer? current = _container;
    if (current == null) {
      throw StateError('World not started. Call World.boot() first.');
    }
    return current;
  }

  static bool get isStarted => _started;

  static Future<void> boot() {
    if (_started) {
      return Future<void>.value();
    }
    final Future<void>? booting = _booting;
    if (booting != null) {
      return booting;
    }

    _booting = () async {
      final AppBoot appBoot = AppBoot();
      final BootResult result = await appBoot.start();
      _container = result.container;
      _started = true;
      _context = WorldContextSnapshot(
        projectId: projectId(),
        lifecycle: lifecyclePhase(),
        activeModules: activeModules(),
        bootedAt: DateTime.now().toUtc(),
      );
      _booting = null;
    }();

    return _booting!;
  }

  static String projectId() {
    if (_container == null) {
      return kProjectId;
    }
    return container.registry.resolve<String>('project_id');
  }

  static LifecyclePhase lifecyclePhase() {
    return container.registry.resolve<LifecycleStore>('lifecycle_store').phase;
  }

  static List<String> activeModules() {
    return container.registry.resolve<ModuleStore>('module_store').activeModuleIds;
  }

  static bool hasService(String key) {
    return container.registry.has(key);
  }

  static List<String> listRegistry() {
    return container.registry.keys();
  }

  static WorldContextSnapshot contextSnapshot() {
    final WorldContextSnapshot? context = _context;
    if (context == null) {
      throw StateError('World context unavailable. Call World.boot() first.');
    }

    return context.copyWith(
      lifecycle: lifecyclePhase(),
      activeModules: activeModules(),
    );
  }

  static Future<void> resetWorld() async {
    if (!_started || _container == null) {
      return boot();
    }

    final AppContainer current = container;
    current.registry
        .resolve<LifecycleStore>('lifecycle_store')
        .setPhase(LifecyclePhase.booting);
    current.registry.resolve<ModuleStore>('module_store').clearAll();
    current.registry.resolve<AuthStore>('auth_store').resetUserContext();
    current.registry.resolve<AppStore>('app_store').reset();

    current.destroy();
    _container = null;
    _started = false;
    _booting = null;
    _context = null;

    await boot();
  }
}
