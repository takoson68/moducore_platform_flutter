// File: lib/projects/project_a/modules/module_descriptor.dart
import 'package:flutter/widgets.dart';

typedef ModulePageBuilder = Widget Function();

class ModuleDescriptor {
  const ModuleDescriptor({
    required this.id,
    required this.label,
    required this.pageBuilder,
  });

  final String id;
  final String label;
  final ModulePageBuilder pageBuilder;
}
