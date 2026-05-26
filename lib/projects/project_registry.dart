import 'project_a/project.dart';
import 'project_b/project.dart';
import 'project_contract.dart';

class ProjectRegistry {
  ProjectRegistry._();

  static final Map<String, ProjectContract> _projects =
      <String, ProjectContract>{
        'project_a': ProjectA(),
        'project_b': ProjectB(),
      };

  static ProjectContract defaultProject() => _projects['project_a']!;

  static String normalizeProjectId(String raw) {
    final String trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return defaultProject().id;
    }
    return trimmed.replaceAll('-', '_');
  }

  static ProjectContract byId(String projectId) {
    return _projects[projectId] ?? defaultProject();
  }

  static List<ProjectContract> all() {
    return _projects.values.toList(growable: false);
  }
}
