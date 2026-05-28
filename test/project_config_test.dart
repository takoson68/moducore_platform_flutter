// File: test/project_config_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:moducore_platform_flutter/projects/dineCore/index.dart'
    as dine_core;
import 'package:moducore_platform_flutter/projects/_template/index.dart'
    as template;
import 'package:moducore_platform_flutter/projects/project_a/index.dart'
    as project_a;
import 'package:moducore_platform_flutter/projects/project_b/index.dart'
    as project_b;

void main() {
  test('project_a exposes Vue-like project config', () {
    final project = project_a.bootstrapProject();
    final config = project.config;

    expect(config.name, 'project_a');
    expect(config.title, 'Project: project_a');
    expect(config.tenantId, 'project_a');
    expect(config.modules, <String>['home', 'settings', 'reports']);
    expect(config.description, isNotEmpty);
  });

  test('dineCore is an independent project scaffold', () {
    final project = dine_core.bootstrapProject();
    final config = project.config;

    expect(config.name, 'dineCore');
    expect(config.title, 'DineCore');
    expect(config.tenantId, 'dineCore');
    expect(config.modules, <String>[
      'entry',
      'menu',
      'cart',
      'checkout',
      'order_tracker',
      'staff_auth',
      'counter',
      'kitchen',
      'dashboard',
      'reports',
      'audit_close',
      'menu_admin',
      'table_admin',
      'restaurant_map_editor',
    ]);
    expect(config.description, contains('餐廳手機點餐'));
  });

  test('project config modules match each project module declaration', () {
    final projectA = project_a.bootstrapProject().config;
    final projectB = project_b.bootstrapProject().config;
    final projectTemplate = template.bootstrapProject().config;
    final dineCore = dine_core.bootstrapProject().config;

    expect(projectA.modules, <String>['home', 'settings', 'reports']);
    expect(projectB.modules, <String>['home']);
    expect(projectTemplate.modules, <String>['home', 'settings']);
    expect(dineCore.modules, <String>[
      'entry',
      'menu',
      'cart',
      'checkout',
      'order_tracker',
      'staff_auth',
      'counter',
      'kitchen',
      'dashboard',
      'reports',
      'audit_close',
      'menu_admin',
      'table_admin',
      'restaurant_map_editor',
    ]);
  });
}
