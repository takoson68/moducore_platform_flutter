// File: lib/main_dineCore.dart
// ignore_for_file: file_names

import 'app_entry.dart';
import 'projects/dineCore/index.dart' as project_entry;

Future<void> main() async {
  final project = project_entry.bootstrapProject();
  await runProjectApp(project);
}
