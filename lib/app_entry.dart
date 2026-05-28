// File: lib/app_entry.dart

import 'package:flutter/material.dart';

import 'core/index.dart';
import 'projects/project_contract.dart';
import 'router/index.dart';
import 'world.dart';

Future<void> runProjectApp(ProjectContract project) async {
  WidgetsFlutterBinding.ensureInitialized();
  await World.boot(projectId: project.id);
  if (project is ProjectActivator) {
    World.container.registry
        .resolve<LifecycleStore>('lifecycle_store')
        .setPhase(LifecyclePhase.activating);
    await (project as ProjectActivator).activate(World.container);
    World.container.registry
        .resolve<LifecycleStore>('lifecycle_store')
        .setPhase(LifecyclePhase.running);
  }

  runApp(ProjectApp(project: project));
}

class ProjectApp extends StatelessWidget {
  const ProjectApp({super.key, required this.project});

  final ProjectContract project;

  @override
  Widget build(BuildContext context) {
    final Map<String, WidgetBuilder> routes = AppRouter(
      registry: World.container.registry,
    ).buildRoutes();

    return WorldLifecycleObserver(
      child: MaterialApp(
        title: project.config.title,
        theme: project.buildTheme(),
        routes: routes,
        home: project.buildLayoutRoot(),
      ),
    );
  }
}
