// File: lib/main_project_a.dart

import 'app_entry.dart';
import 'projects/project_a/index.dart' as project_entry;

Future<void> main() async {
  final project = project_entry.bootstrapProject();
  await runProjectApp(project);
}
