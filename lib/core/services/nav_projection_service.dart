// File: lib/core/services/nav_projection_service.dart
class NavProjectionEntry {
  const NavProjectionEntry({
    required this.path,
    required this.label,
    required this.area,
    this.order = 0,
    this.parent,
    this.link = true,
  });

  final String path;
  final String label;
  final String area;
  final int order;
  final String? parent;
  final bool link;
}

class NavProjectionResult {
  const NavProjectionResult({
    required this.topbar,
    required this.sidebar,
  });

  final List<NavProjectionEntry> topbar;
  final List<NavProjectionEntry> sidebar;
}

class NavProjectionService {
  const NavProjectionService();

  NavProjectionResult resolve(
    List<NavProjectionEntry> routes, {
    List<String> defaultAreas = const <String>['sidebar'],
  }) {
    final List<NavProjectionEntry> topbar = <NavProjectionEntry>[];
    final List<NavProjectionEntry> sidebar = <NavProjectionEntry>[];

    for (final NavProjectionEntry route in routes) {
      final String area = route.area.trim();
      if (area == 'topbar') {
        topbar.add(route);
        continue;
      }
      if (area == 'sidebar') {
        sidebar.add(route);
        continue;
      }

      for (final String fallbackArea in defaultAreas) {
        if (fallbackArea == 'topbar') {
          topbar.add(route);
        } else if (fallbackArea == 'sidebar') {
          sidebar.add(route);
        }
      }
    }

    int sortByOrderThenLabel(NavProjectionEntry a, NavProjectionEntry b) {
      final int orderDiff = a.order.compareTo(b.order);
      if (orderDiff != 0) {
        return orderDiff;
      }
      return a.label.compareTo(b.label);
    }

    topbar.sort(sortByOrderThenLabel);
    sidebar.sort(sortByOrderThenLabel);

    return NavProjectionResult(topbar: topbar, sidebar: sidebar);
  }
}
