import 'package:flutter/widgets.dart';

import '../pages/home_page.dart';

Map<String, WidgetBuilder> buildProjectARoutes() {
  return <String, WidgetBuilder>{'/': (_) => const HomePage()};
}
