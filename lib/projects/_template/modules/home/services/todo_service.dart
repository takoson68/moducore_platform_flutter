// File: lib/projects/_template/modules/home/services/todo_service.dart

import '../models/index.dart';

class TodoService {
  Future<List<TodoModel>> fetchTodos() async {
    return <TodoModel>[TodoModel(id: '1', title: 'Template Todo', done: false)];
  }
}
