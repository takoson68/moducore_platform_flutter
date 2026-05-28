// File: test/world_runtime_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:moducore_platform_flutter/core/index.dart';
import 'package:moducore_platform_flutter/world.dart';

void main() {
  test('World boot is reentrant and deduplicated', () async {
    await World.boot(projectId: 'test_project');
    final AppContainer first = World.container;

    await World.boot(projectId: 'test_project');
    final AppContainer second = World.container;

    expect(identical(first, second), isTrue);
    expect(World.isStarted, isTrue);
    expect(World.lifecyclePhase(), LifecyclePhase.running);
  });

  test('World diagnostics API exposes registry and context', () async {
    await World.boot(projectId: 'test_project');

    expect(World.hasService('project_id'), isTrue);
    expect(World.hasService('logger'), isTrue);
    expect(World.hasService('non_exist_service'), isFalse);

    final List<String> registryKeys = World.listRegistry();
    expect(registryKeys.contains('project_id'), isTrue);
    expect(registryKeys.contains('module_store'), isTrue);

    final WorldContextSnapshot context = World.contextSnapshot();
    expect(context.projectId, isNotEmpty);
    expect(context.lifecycle, LifecyclePhase.running);
    expect(context.bootedAt.isUtc, isTrue);
  });

  test('World reset clears runtime stores and boots again', () async {
    await World.boot(projectId: 'test_project');

    final ModuleStore moduleStore = World.container.registry
        .resolve<ModuleStore>('module_store');
    final AuthStore authStore = World.container.registry.resolve<AuthStore>(
      'auth_store',
    );

    moduleStore.setModules(<String>['home', 'settings']);
    authStore.login();

    await World.resetWorld();

    final ModuleStore afterModuleStore = World.container.registry
        .resolve<ModuleStore>('module_store');
    final AuthStore afterAuthStore = World.container.registry
        .resolve<AuthStore>('auth_store');

    expect(afterModuleStore.activeModuleIds, isEmpty);
    expect(afterAuthStore.isLoggedIn, isFalse);
    expect(World.lifecyclePhase(), LifecyclePhase.running);
  });

  test('World exposes typed capability contracts', () async {
    await World.boot(projectId: 'test_project');

    expect(World.api(), isA<ApiContract>());
    expect(World.auth(), isA<AuthContract>());
    expect(World.eventBus(), isA<EventBusContract>());
    expect(World.storage(), isA<StorageContract>());

    World.storage().set('capability-check', 'ok');
    expect(World.storage().get('capability-check'), 'ok');
  });
}
