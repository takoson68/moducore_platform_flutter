// File: lib/projects/project_b/modules/home/index.dart
import 'package:flutter/widgets.dart';

import 'pages/index.dart';

class HomeModule {
  const HomeModule();

  String get id => 'home';

  Widget buildHomePage() => const HomePage();
}
