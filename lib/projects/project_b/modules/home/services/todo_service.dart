// File: lib/projects/project_b/modules/home/services/todo_service.dart

import '../models/index.dart';

class TodoService {
  Future<List<TodoModel>> fetchTodos() async {
    return <TodoModel>[
      TodoModel(id: 'b1', title: 'Project B Todo', done: false),
    ];
  }
}
