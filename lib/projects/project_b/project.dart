// File: lib/projects/project_b/project.dart

import 'package:flutter/material.dart';

import '../../core/index.dart';
import '../project_assembly.dart';
import '../project_contract.dart';
import 'layout/layout_root.dart';
import 'layout/theme.dart';
import 'modules/index.dart';
import 'register.dart';

class _Project implements ProjectContract, ProjectActivator {
  _Project();

  static const ProjectBRegister _register = ProjectBRegister();
  List<ProjectPageProjection> _pages = <ProjectPageProjection>[];

  @override
  String get id => 'project_b';

  @override
  ProjectConfig get config {
    final List<String> moduleIds = collectProjectBModules()
        .map((module) => module.id)
        .toList(growable: false);

    return ProjectConfig(
      name: id,
      title: 'Project: $id',
      tenantId: id,
      modules: moduleIds,
      description: 'Flutter sample project using the same runtime loop.',
    );
  }

  @override
  Future<void> activate(AppContainer container) async {
    _pages = _register.activate(container);
  }

  @override
  ThemeData buildTheme() => buildProjectTheme();

  @override
  Widget buildLayoutRoot() {
    return LayoutRoot(projectTitle: config.title, pages: _pages);
  }
}

ProjectContract bootstrapProject() => _Project();
