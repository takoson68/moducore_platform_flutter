import 'package:flutter/material.dart';

import 'projects/project_contract.dart';
import 'projects/project_registry.dart';
import 'world.dart';

const String _projectFromEnv = String.fromEnvironment('FLUTTER_PROJECT');

ProjectContract selectProjectForStartup() {
  if (_projectFromEnv.trim().isEmpty) {
    throw StateError(
      'FLUTTER_PROJECT is not set. Please set Flutter_PROJECT in .env or pass --dart-define=FLUTTER_PROJECT=<project_id>.',
    );
  }

  final String normalizedProjectId = ProjectRegistry.normalizeProjectId(
    _projectFromEnv,
  );
  return ProjectRegistry.byId(normalizedProjectId);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await World.boot();

  runApp(MyApp(project: selectProjectForStartup()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.project});

  final ProjectContract project;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Moducore Platform - ${project.name}',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: Scaffold(
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text('Project: ${project.id} (${project.name})'),
              const SizedBox(height: 16),
              project.buildHome(),
            ],
          ),
        ),
      ),
    );
  }
}
