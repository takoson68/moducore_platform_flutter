// File: lib/projects/project_b/layout/layout_root.dart
import 'package:flutter/material.dart';

import 'app_shell.dart';

class LayoutRoot extends StatelessWidget {
  const LayoutRoot({
    super.key,
    required this.projectTitle,
    required this.child,
  });

  final String projectTitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(projectTitle, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}
