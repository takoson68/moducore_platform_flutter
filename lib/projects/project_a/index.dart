// File: lib/projects/project_a/index.dart
import 'package:flutter/material.dart';

import '../project_contract.dart';
import 'layout/layout_root.dart';
import 'layout/theme.dart';
import 'register.dart';

const String _projectId = String.fromEnvironment(
  'PROJECT_ID',
  defaultValue: 'project_a',
);

ProjectContract bootstrapProject() => const _Project();

class _Project implements ProjectContract {
  const _Project();

  static const ProjectARegister _register = ProjectARegister();

  @override
  String get id => _projectId;

  @override
  ThemeData buildTheme() => buildProjectTheme();

  @override
  Widget buildLayoutRoot() {
    return LayoutRoot(
      projectTitle: 'Project: $id',
      pages: _register.buildPageProjection(),
    );
  }
}
