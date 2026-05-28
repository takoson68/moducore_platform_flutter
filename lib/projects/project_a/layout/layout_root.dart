// File: lib/projects/project_a/layout/layout_root.dart

import 'package:flutter/material.dart';

import '../../project_assembly.dart';
import 'app_shell.dart';

class LayoutRoot extends StatefulWidget {
  const LayoutRoot({
    super.key,
    required this.projectTitle,
    required this.pages,
  });

  final String projectTitle;
  final List<ProjectPageProjection> pages;

  @override
  State<LayoutRoot> createState() => _LayoutRootState();
}

class _LayoutRootState extends State<LayoutRoot> {
  int _currentPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final ProjectPageProjection currentPage = widget.pages[_currentPageIndex];

    return AppShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            widget.projectTitle,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          SegmentedButton<int>(
            segments: <ButtonSegment<int>>[
              for (int i = 0; i < widget.pages.length; i++)
                ButtonSegment<int>(
                  value: i,
                  label: Text(widget.pages[i].label),
                ),
            ],
            selected: <int>{_currentPageIndex},
            onSelectionChanged: (Set<int> selected) {
              setState(() {
                _currentPageIndex = selected.first;
              });
            },
          ),
          const SizedBox(height: 20),
          Expanded(child: currentPage.page),
        ],
      ),
    );
  }
}
