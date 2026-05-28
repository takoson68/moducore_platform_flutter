// File: lib/projects/_template/modules/home/models/todo_model.dart

class TodoModel {
  TodoModel({required this.id, required this.title, this.done = false});

  final String id;
  final String title;
  final bool done;
}
