import 'package:flutter_test/flutter_test.dart';
import 'package:moducore_platform_flutter/main.dart';
import 'package:moducore_platform_flutter/projects/project_registry.dart';

const String _projectFromEnv = String.fromEnvironment('FLUTTER_PROJECT');

void main() {
  test('startup project requires FLUTTER_PROJECT dart-define', () {
    if (_projectFromEnv.trim().isEmpty) {
      expect(() => selectProjectForStartup(), throwsA(isA<StateError>()));
      return;
    }

    final project = selectProjectForStartup();
    final expected = ProjectRegistry.byId(
      ProjectRegistry.normalizeProjectId(_projectFromEnv),
    );

    expect(project.id, expected.id);
  });

  testWidgets('App renders selected project id on screen', (
    WidgetTester tester,
  ) async {
    if (_projectFromEnv.trim().isEmpty) {
      return;
    }

    final project = selectProjectForStartup();
    await tester.pumpWidget(MyApp(project: project));

    expect(find.textContaining('Project: ${project.id}'), findsOneWidget);
  });
}
