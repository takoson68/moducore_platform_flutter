// File: lib/projects/project_contract.dart

import 'package:flutter/material.dart';

import '../core/index.dart';

abstract class ProjectContract {
  String get id;

  ThemeData buildTheme();

  Widget buildLayoutRoot();
}

abstract interface class ProjectActivator {
  Future<void> activate(AppContainer container);
}
