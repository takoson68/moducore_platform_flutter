// File: lib/projects/project_a/index.dart

import 'package:flutter/material.dart';

import '../../core/index.dart';
import '../project_assembly.dart';
import '../project_contract.dart';
import 'layout/layout_root.dart';
import 'layout/theme.dart';
import 'register.dart';

ProjectContract bootstrapProject() => _Project();

class _Project implements ProjectContract, ProjectActivator {
  _Project();

  static const ProjectARegister _register = ProjectARegister();
  List<ProjectPageProjection> _pages = <ProjectPageProjection>[];

  @override
  String get id => 'project_a';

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
