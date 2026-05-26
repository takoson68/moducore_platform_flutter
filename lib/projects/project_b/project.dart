import 'package:flutter/widgets.dart';

import '../project_contract.dart';
import 'pages/home_page.dart';

class ProjectB implements ProjectContract {
  @override
  String get id => 'project_b';

  @override
  String get name => 'Project B';

  @override
  Widget buildHome() => const HomePageB();
}
