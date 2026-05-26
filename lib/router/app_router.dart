// File: lib/router/app_router.dart
import 'package:flutter/widgets.dart';

import '../projects/project_a/modules/home/router/routes.dart';

class AppRouter {
  Map<String, WidgetBuilder> buildRoutes() {
    return buildHomeModuleRoutes();
  }
}
