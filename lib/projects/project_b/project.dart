// File: lib/projects/project_b/project.dart

import 'package:flutter/material.dart';

import '../../core/index.dart';
import '../project_assembly.dart';
import '../project_contract.dart';
import 'layout/layout_root.dart';
import 'layout/theme.dart';
import 'register.dart';

class _Project implements ProjectContract, ProjectActivator {
  _Project();

  static const ProjectBRegister _register = ProjectBRegister();
  List<ProjectPageProjection> _pages = <ProjectPageProjection>[];

  @override
  String get id => 'project_b';

  @override
  Future<void> activate(AppContainer container) async {
    _pages = _register.activate(container);
  }

  @override
  ThemeData buildTheme() => buildProjectTheme();

  @override
  Widget buildLayoutRoot() {
    return LayoutRoot(projectTitle: 'Project: $id', pages: _pages);
  }
}

ProjectContract bootstrapProject() => _Project();
