// File: test/widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moducore_platform_flutter/core/index.dart';
import 'package:moducore_platform_flutter/app_entry.dart';
import 'package:moducore_platform_flutter/projects/dineCore/index.dart'
    as dine_core;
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

  testWidgets('DineCore shell groups customer and staff modules', (
    WidgetTester tester,
  ) async {
    final project = dine_core.bootstrapProject();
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

    expect(find.text('DineCore'), findsOneWidget);
    expect(find.text('顧客端'), findsOneWidget);
    expect(find.text('商家端'), findsOneWidget);
    expect(find.text('入桌'), findsWidgets);
    expect(find.text('菜單'), findsOneWidget);
    expect(find.text('櫃台'), findsOneWidget);
    expect(find.text('餐廳地圖'), findsOneWidget);
    expect(find.text('Home'), findsNothing);
    expect(find.text('Settings'), findsNothing);
  });

  testWidgets('DineCore customer mock flow submits an order', (
    WidgetTester tester,
  ) async {
    final project = dine_core.bootstrapProject();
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

    await tester.tap(find.text('進入 A01 桌'));
    await tester.pump();
    expect(find.text('已建立顧客點餐 session。'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, '菜單').first);
    await tester.pump();
    await tester.tap(find.text(r'$180'));
    await tester.pump();

    await tester.tap(find.widgetWithText(FilledButton, '購物車').first);
    await tester.pump();
    expect(find.text('紅燒牛肉麵'), findsOneWidget);
    expect(find.text('本批合計：\$180'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, '確認訂單').first);
    await tester.pump();
    await tester.tap(find.text('確認本批餐點並送單'));
    await tester.pump();
    expect(find.text('已送出 MOCK-0001，可到訂單追蹤查看。'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, '訂單追蹤').first);
    await tester.pump();
    expect(find.text('MOCK-0001'), findsOneWidget);
    expect(find.text('桌號 A01，狀態：已送單'), findsOneWidget);
    expect(find.text('合計：\$180'), findsOneWidget);
  });
}
