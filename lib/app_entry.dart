// File: lib/app_entry.dart
import 'package:flutter/material.dart';

import 'projects/project_contract.dart';
import 'world.dart';

Future<void> runProjectApp(ProjectContract project) async {
  WidgetsFlutterBinding.ensureInitialized();
  await World.boot();

  runApp(ProjectApp(project: project));
}

class ProjectApp extends StatelessWidget {
  const ProjectApp({super.key, required this.project});

  final ProjectContract project;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Moducore Platform - ${project.id}',
      theme: project.buildTheme(),
      home: project.buildLayoutRoot(),
    );
  }
}
