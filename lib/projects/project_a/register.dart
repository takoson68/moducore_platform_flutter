// File: lib/projects/project_a/register.dart
import 'package:flutter/widgets.dart';

import 'modules/index.dart';
import 'modules/module_descriptor.dart';

class ProjectPageProjection {
  const ProjectPageProjection({
    required this.id,
    required this.label,
    required this.page,
  });

  final String id;
  final String label;
  final Widget page;
}

class ProjectARegister {
  const ProjectARegister();

  List<ProjectPageProjection> buildPageProjection() {
    final List<ModuleDescriptor> modules = collectProjectAModules();

    return modules
        .map(
          (ModuleDescriptor module) => ProjectPageProjection(
            id: module.id,
            label: module.label,
            page: module.pageBuilder(),
          ),
        )
        .toList(growable: false);
  }
}
