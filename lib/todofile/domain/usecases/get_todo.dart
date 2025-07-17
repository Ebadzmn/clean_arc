import 'package:clean_todo/todofile/domain/entities/todo.dart';
import 'package:clean_todo/todofile/domain/repositories/toto_repository.dart';

class GetTodo {
  final TodoRepository repository;

  GetTodo(this.repository);

  Future<List<Todo>> call() async {
    return await repository.getTodo();
  }
}
