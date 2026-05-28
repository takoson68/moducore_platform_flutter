// File: lib/projects/_template/modules/home/router/routes.dart

import 'package:flutter/widgets.dart';

import '../pages/index.dart';

Map<String, WidgetBuilder> buildHomeModuleRoutes() {
  return <String, WidgetBuilder>{'/': (_) => const HomePage()};
}
