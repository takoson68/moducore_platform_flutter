// File: lib/projects/project_contract.dart
import 'package:flutter/material.dart';

abstract interface class ProjectContract {
  String get id;

  ThemeData buildTheme();

  Widget buildLayoutRoot();
}
