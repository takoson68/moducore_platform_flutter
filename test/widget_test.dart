import 'package:flutter_test/flutter_test.dart';
import 'package:moducore_platform_flutter/app_entry.dart';
import 'package:moducore_platform_flutter/projects/project_a/index.dart' as project_a;
import 'package:moducore_platform_flutter/world.dart';

void main() {
  testWidgets('Project A app renders module menu items', (WidgetTester tester) async {
    await World.boot();
    await tester.pumpWidget(ProjectApp(project: project_a.bootstrapProject()));

    expect(find.textContaining('Project: project_a'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Reports'), findsOneWidget);
  });
}
