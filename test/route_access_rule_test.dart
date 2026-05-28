// File: test/route_access_rule_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moducore_platform_flutter/core/index.dart';
import 'package:moducore_platform_flutter/projects/module_setup.dart';
import 'package:moducore_platform_flutter/router/index.dart';

void main() {
  test('route access rule rejects public=true auth=false', () {
    final ServiceRegistry registry = ServiceRegistry();
    final ModuleRegisterFacade facade = ModuleRegisterFacade(
      registry: registry,
    );

    final List<ModuleRouteDescriptor> routes = <ModuleRouteDescriptor>[
      ModuleRouteDescriptor(
        path: 'invalid',
        label: 'Invalid',
        builder: (_) => const SizedBox.shrink(),
        access: const ModuleAccess(public: true, auth: false),
      ),
    ];

    expect(() => facade.routes(routes), throwsA(isA<StateError>()));
  });

  test('route access rule skips disabled route', () {
    final ServiceRegistry registry = ServiceRegistry();
    final ModuleRegisterFacade facade = ModuleRegisterFacade(
      registry: registry,
    );

    final List<ModuleRouteDescriptor> routes = <ModuleRouteDescriptor>[
      ModuleRouteDescriptor(
        path: 'disabled',
        label: 'Disabled',
        builder: (_) => const SizedBox.shrink(),
        access: const ModuleAccess(public: false, auth: false),
      ),
      ModuleRouteDescriptor(
        path: 'ok',
        label: 'OK',
        builder: (_) => const SizedBox.shrink(),
        access: const ModuleAccess(public: true, auth: true),
      ),
    ];

    facade.routes(routes);

    final List<ModuleRouteDescriptor> bucket = registry
        .resolve<List<ModuleRouteDescriptor>>('module_routes_bucket');
    expect(bucket.length, 1);
    expect(bucket.first.path, 'ok');
  });

  test('route access rule accepts auth-only route', () {
    final ServiceRegistry registry = ServiceRegistry();
    final ModuleRegisterFacade facade = ModuleRegisterFacade(
      registry: registry,
    );

    facade.routes(<ModuleRouteDescriptor>[
      ModuleRouteDescriptor(
        path: 'secure',
        label: 'Secure',
        builder: (_) => const SizedBox.shrink(),
        access: const ModuleAccess(public: false, auth: true),
      ),
    ]);

    final List<ModuleRouteDescriptor> bucket = registry
        .resolve<List<ModuleRouteDescriptor>>('module_routes_bucket');
    expect(bucket.length, 1);
    expect(bucket.first.path, 'secure');
  });

  test('ui slot and store registration still works', () {
    final ServiceRegistry registry = ServiceRegistry();
    final ModuleRegisterFacade facade = ModuleRegisterFacade(
      registry: registry,
    );

    facade.store('demo_store', () => <String, Object>{'ok': true});
    facade.uiSlot(
      ModuleUiSlotDescriptor(
        slot: 'topbar',
        widgetBuilder: (_) => const SizedBox.shrink(),
      ),
    );

    final Object demoStore = registry.resolve<Object>('demo_store');
    final List<ModuleUiSlotDescriptor> uiSlots = registry
        .resolve<List<ModuleUiSlotDescriptor>>('module_ui_slot_bucket');

    expect((demoStore as Map<String, Object>)['ok'], isTrue);
    expect(uiSlots.length, 1);
    expect(uiSlots.first.slot, 'topbar');
  });

  test('app router builds routes from runtime module bucket', () {
    final AppContainer container = AppContainer.buildDefault(projectId: 'test');
    final ModuleRegisterFacade facade = ModuleRegisterFacade(
      registry: container.registry,
    );

    facade.routes(<ModuleRouteDescriptor>[
      ModuleRouteDescriptor(
        path: 'home',
        label: 'Home',
        builder: (_) => const Text('Home'),
        access: const ModuleAccess(public: true, auth: true),
      ),
    ]);

    final Map<String, WidgetBuilder> routes = AppRouter(
      registry: container.registry,
    ).buildRoutes();

    expect(routes.keys, contains('/home'));
  });
}
