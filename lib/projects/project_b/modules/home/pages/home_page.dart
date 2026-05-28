// File: lib/projects/project_b/modules/home/pages/home_page.dart

import 'package:flutter/material.dart';

import '../widgets/index.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: AppHeader(title: 'Project B Home'));
  }
}
