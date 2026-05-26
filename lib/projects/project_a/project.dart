import 'package:flutter/widgets.dart';

import '../project_contract.dart';
import 'pages/home_page.dart';

class ProjectA implements ProjectContract {
  @override
  String get id => 'project_a';

  @override
  String get name => 'Project A';

  @override
  Widget buildHome() => const HomePage();
}
