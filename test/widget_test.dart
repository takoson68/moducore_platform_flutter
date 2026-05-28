// File: test/widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moducore_platform_flutter/core/index.dart';
import 'package:moducore_platform_flutter/app_entry.dart';
import 'package:moducore_platform_flutter/projects/project_a/index.dart'
    as project_a;
import 'package:moducore_platform_flutter/projects/project_b/index.dart'
    as project_b;
import 'package:moducore_platform_flutter/projects/project_contract.dart';
import 'package:moducore_platform_flutter/world.dart';

void main() {
  testWidgets('Project A app renders module menu items', (
    WidgetTester tester,
  ) async {
    final project = project_a.bootstrapProject();
    await World.boot(projectId: project.id);
    if (project is ProjectActivator) {
      await (project as ProjectActivator).activate(World.container);
    }
    await tester.pumpWidget(ProjectApp(project: project));

    expect(find.textContaining('Project: project_a'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Reports'), findsOneWidget);
  });

  testWidgets('Project app bridges Flutter lifecycle to world state', (
    WidgetTester tester,
  ) async {
    final project = project_a.bootstrapProject();
    await World.boot(projectId: project.id);
    if (project is ProjectActivator) {
      await (project as ProjectActivator).activate(World.container);
    }
    await tester.pumpWidget(ProjectApp(project: project));

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    expect(World.lifecyclePhase(), LifecyclePhase.background);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    expect(World.lifecyclePhase(), LifecyclePhase.resumed);
  });

  testWidgets('Project B scaffold renders through project assembly', (
    WidgetTester tester,
  ) async {
    final project = project_b.bootstrapProject();
    final AppContainer container = AppContainer.buildDefault(
      projectId: project.id,
    );
    if (project is ProjectActivator) {
      await (project as ProjectActivator).activate(container);
    }

    await tester.pumpWidget(
      MaterialApp(
        title: project.id,
        theme: project.buildTheme(),
        home: project.buildLayoutRoot(),
      ),
    );

    expect(find.textContaining('Project: project_b'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Project B Home'), findsOneWidget);
  });
}
