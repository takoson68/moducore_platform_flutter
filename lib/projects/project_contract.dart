import 'package:flutter/widgets.dart';

abstract interface class ProjectContract {
  String get id;
  String get name;
  Widget buildHome();
}
