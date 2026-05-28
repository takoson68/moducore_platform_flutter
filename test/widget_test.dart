import 'package:flutter_test/flutter_test.dart';
import 'package:moducore_platform_flutter/app_entry.dart';
import 'package:moducore_platform_flutter/projects/project_a/index.dart'
    as project_a;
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
}
