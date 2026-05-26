import 'package:flutter/widgets.dart';

import '../projects/project_a/router/routes.dart';

class AppRouter {
  Map<String, WidgetBuilder> buildRoutes() {
    return buildProjectARoutes();
  }
}
