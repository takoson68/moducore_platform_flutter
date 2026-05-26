class TodoModel {
  TodoModel({required this.id, required this.title, this.done = false});

  final String id;
  final String title;
  final bool done;
}
