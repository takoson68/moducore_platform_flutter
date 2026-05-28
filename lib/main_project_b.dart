import 'app_entry.dart';
import 'projects/project_b/index.dart' as project_entry;

Future<void> main() async {
  final project = project_entry.bootstrapProject();
  await runProjectApp(project);
}
