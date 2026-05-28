// File: lib/projects/dineCore/index.dart

import 'package:flutter/material.dart';

import '../../core/index.dart';
import '../project_assembly.dart';
import '../project_contract.dart';
import 'layout/layout_root.dart';
import 'layout/theme.dart';
import 'modules/index.dart';
import 'register.dart';
import 'services/index.dart';

ProjectContract bootstrapProject() => _Project();

class _Project implements ProjectContract, ProjectActivator {
  _Project();

  static const ProjectRegister _register = ProjectRegister();
  final DineCoreGuestOrderingFlow _guestFlow = DineCoreGuestOrderingFlow();
  List<ProjectPageProjection> _pages = <ProjectPageProjection>[];

  @override
  String get id => 'dineCore';

  @override
  ProjectConfig get config {
    final List<String> moduleIds = collectProjectModules()
        .map((module) => module.id)
        .toList(growable: false);

    return ProjectConfig(
      name: id,
      title: 'DineCore',
      tenantId: id,
      modules: moduleIds,
      description:
          '餐廳手機點餐與員工工作台專案，先以 Flutter runtime 小閉環 scaffold 承接 Vue 參考專案移植。',
    );
  }

  @override
  Future<void> activate(AppContainer container) async {
    _pages = _register.activate(container, guestFlow: _guestFlow);
  }

  @override
  ThemeData buildTheme() => buildProjectTheme();

  @override
  Widget buildLayoutRoot() {
    return LayoutRoot(
      projectTitle: config.title,
      pages: _pages,
      guestFlow: _guestFlow,
    );
  }
}
