// File: lib/projects/project_b/project.dart
import 'package:flutter/material.dart';

import '../project_contract.dart';
import 'layout/index.dart' as layout;
import 'modules/home/index.dart';

const String _projectId = String.fromEnvironment(
  'PROJECT_ID',
  defaultValue: 'project_b',
);

class _Project implements ProjectContract {
  const _Project();

  static const HomeModule _homeModule = HomeModule();

  @override
  String get id => _projectId;

  @override
  ThemeData buildTheme() => layout.buildProjectTheme();

  @override
  Widget buildLayoutRoot() {
    return layout.LayoutRoot(
      projectTitle: 'Project: $id',
      child: _homeModule.buildHomePage(),
    );
  }
}

ProjectContract bootstrapProject() => const _Project();
