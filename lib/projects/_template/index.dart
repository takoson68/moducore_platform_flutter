// File: lib/projects/_template/index.dart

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

  static const ProjectRegister _register = ProjectRegister();
  List<ProjectPageProjection> _pages = <ProjectPageProjection>[];

  @override
  String get id => '_template';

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
