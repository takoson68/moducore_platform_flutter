// File: lib/projects/dineCore/layout/layout_root.dart

import 'package:flutter/material.dart';

import '../../project_assembly.dart';
import 'app_shell.dart';
import '../services/index.dart';

class LayoutRoot extends StatefulWidget {
  const LayoutRoot({
    super.key,
    required this.projectTitle,
    required this.pages,
    required this.guestFlow,
  });

  final String projectTitle;
  final List<ProjectPageProjection> pages;
  final DineCoreGuestOrderingFlow guestFlow;

  @override
  State<LayoutRoot> createState() => _LayoutRootState();
}

class _LayoutRootState extends State<LayoutRoot> {
  int _currentPageIndex = 0;

  static const Set<String> _customerModuleIds = <String>{
    'entry',
    'menu',
    'cart',
    'checkout',
    'order_tracker',
  };

  static const Set<String> _staffModuleIds = <String>{
    'staff_auth',
    'counter',
    'kitchen',
    'dashboard',
    'reports',
    'audit_close',
    'menu_admin',
    'table_admin',
    'restaurant_map_editor',
  };

  @override
  void didUpdateWidget(covariant LayoutRoot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_currentPageIndex >= widget.pages.length) {
      _currentPageIndex = widget.pages.isEmpty ? 0 : widget.pages.length - 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool hasPages = widget.pages.isNotEmpty;
    final int currentPageIndex = hasPages
        ? _currentPageIndex.clamp(0, widget.pages.length - 1)
        : 0;
    final ProjectPageProjection? currentPage = hasPages
        ? widget.pages[currentPageIndex]
        : null;
    final _DineCorePageGroups groups = _DineCorePageGroups.fromPages(
      widget.pages,
    );

    return DineCoreGuestFlowScope(
      flow: widget.guestFlow,
      child: AppShell(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool wide = constraints.maxWidth >= 840;

            if (wide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  SizedBox(
                    width: 260,
                    child: _DineCoreNavigation(
                      projectTitle: widget.projectTitle,
                      groups: groups,
                      selectedIndex: currentPageIndex,
                      onSelected: _selectPage,
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(child: _DineCoreContent(currentPage: currentPage)),
                ],
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _DineCoreNavigation(
                  projectTitle: widget.projectTitle,
                  groups: groups,
                  selectedIndex: currentPageIndex,
                  onSelected: _selectPage,
                ),
                const SizedBox(height: 16),
                Expanded(child: _DineCoreContent(currentPage: currentPage)),
              ],
            );
          },
        ),
      ),
    );
  }

  void _selectPage(int index) {
    setState(() {
      _currentPageIndex = index;
    });
  }
}

class _DineCoreNavigation extends StatelessWidget {
  const _DineCoreNavigation({
    required this.projectTitle,
    required this.groups,
    required this.selectedIndex,
    required this.onSelected,
  });

  final String projectTitle;
  final _DineCorePageGroups groups;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(projectTitle, style: textTheme.headlineMedium),
        const SizedBox(height: 4),
        Text('餐廳手機點餐與員工工作台', style: textTheme.bodyMedium),
        const SizedBox(height: 20),
        if (groups.hasPages) ...<Widget>[
          _DineCoreNavSection(
            title: '顧客端',
            pages: groups.customer,
            selectedIndex: selectedIndex,
            onSelected: onSelected,
          ),
          const SizedBox(height: 16),
          _DineCoreNavSection(
            title: '商家端',
            pages: groups.staff,
            selectedIndex: selectedIndex,
            onSelected: onSelected,
          ),
          if (groups.other.isNotEmpty) ...<Widget>[
            const SizedBox(height: 16),
            _DineCoreNavSection(
              title: '其他',
              pages: groups.other,
              selectedIndex: selectedIndex,
              onSelected: onSelected,
            ),
          ],
        ] else
          const Text('No active modules.'),
      ],
    );
  }
}

class _DineCoreNavSection extends StatelessWidget {
  const _DineCoreNavSection({
    required this.title,
    required this.pages,
    required this.selectedIndex,
    required this.onSelected,
  });

  final String title;
  final List<_IndexedPage> pages;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    if (pages.isEmpty) {
      return const SizedBox.shrink();
    }

    final TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(title, style: textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            for (final _IndexedPage page in pages)
              _DineCoreNavButton(
                page: page,
                selected: page.index == selectedIndex,
                onPressed: () => onSelected(page.index),
              ),
          ],
        ),
      ],
    );
  }
}

class _DineCoreNavButton extends StatelessWidget {
  const _DineCoreNavButton({
    required this.page,
    required this.selected,
    required this.onPressed,
  });

  final _IndexedPage page;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonalIcon(
      onPressed: onPressed,
      icon: Icon(selected ? Icons.radio_button_checked : Icons.circle_outlined),
      label: Text(page.page.label),
    );
  }
}

class _DineCoreContent extends StatelessWidget {
  const _DineCoreContent({required this.currentPage});

  final ProjectPageProjection? currentPage;

  @override
  Widget build(BuildContext context) {
    final ProjectPageProjection? page = currentPage;

    if (page == null) {
      return const Align(
        alignment: Alignment.topLeft,
        child: Text('No active modules.'),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(page.label, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        Expanded(child: page.page),
      ],
    );
  }
}

class _DineCorePageGroups {
  const _DineCorePageGroups({
    required this.customer,
    required this.staff,
    required this.other,
  });

  final List<_IndexedPage> customer;
  final List<_IndexedPage> staff;
  final List<_IndexedPage> other;

  bool get hasPages =>
      customer.isNotEmpty || staff.isNotEmpty || other.isNotEmpty;

  static _DineCorePageGroups fromPages(List<ProjectPageProjection> pages) {
    final List<_IndexedPage> customer = <_IndexedPage>[];
    final List<_IndexedPage> staff = <_IndexedPage>[];
    final List<_IndexedPage> other = <_IndexedPage>[];

    for (int i = 0; i < pages.length; i++) {
      final ProjectPageProjection page = pages[i];
      final _IndexedPage indexed = _IndexedPage(index: i, page: page);

      if (_LayoutRootState._customerModuleIds.contains(page.id)) {
        customer.add(indexed);
      } else if (_LayoutRootState._staffModuleIds.contains(page.id)) {
        staff.add(indexed);
      } else {
        other.add(indexed);
      }
    }

    return _DineCorePageGroups(
      customer: List<_IndexedPage>.unmodifiable(customer),
      staff: List<_IndexedPage>.unmodifiable(staff),
      other: List<_IndexedPage>.unmodifiable(other),
    );
  }
}

class _IndexedPage {
  const _IndexedPage({required this.index, required this.page});

  final int index;
  final ProjectPageProjection page;
}
