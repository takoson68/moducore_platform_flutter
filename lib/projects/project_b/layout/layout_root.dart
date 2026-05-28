// File: lib/projects/project_b/layout/layout_root.dart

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
    final bool hasPages = widget.pages.isNotEmpty;
    final int currentPageIndex = hasPages
        ? _currentPageIndex.clamp(0, widget.pages.length - 1)
        : 0;
    final ProjectPageProjection? currentPage = hasPages
        ? widget.pages[currentPageIndex]
        : null;

    return AppShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            widget.projectTitle,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          if (hasPages)
            SegmentedButton<int>(
              segments: <ButtonSegment<int>>[
                for (int i = 0; i < widget.pages.length; i++)
                  ButtonSegment<int>(
                    value: i,
                    label: Text(widget.pages[i].label),
                  ),
              ],
              selected: <int>{currentPageIndex},
              onSelectionChanged: (Set<int> selected) {
                setState(() {
                  _currentPageIndex = selected.first;
                });
              },
            )
          else
            const Text('No active modules.'),
          const SizedBox(height: 20),
          Expanded(child: currentPage?.page ?? const SizedBox.shrink()),
        ],
      ),
    );
  }
}
