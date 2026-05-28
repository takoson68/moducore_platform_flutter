// File: lib/projects/project_contract.dart

import 'package:flutter/material.dart';

import '../core/index.dart';

class ProjectConfig {
  const ProjectConfig({
    required this.name,
    required this.title,
    required this.tenantId,
    required this.modules,
    this.description = '',
  });

  final String name;
  final String title;
  final String tenantId;
  final List<String> modules;
  final String description;
}

abstract class ProjectContract {
  String get id;

  ProjectConfig get config => ProjectConfig(
    name: id,
    title: 'Project: $id',
    tenantId: id,
    modules: const <String>[],
  );

  ThemeData buildTheme();

  Widget buildLayoutRoot();
}

abstract interface class ProjectActivator {
  Future<void> activate(AppContainer container);
}
