import '../models/todo_model.dart';

class TodoService {
  Future<List<TodoModel>> fetchTodos() async {
    return <TodoModel>[
      TodoModel(id: '1', title: 'Project A Todo', done: false),
    ];
  }
}
