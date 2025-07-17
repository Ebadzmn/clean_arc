import 'package:clean_todo/todofile/domain/entities/todo.dart';
import 'package:clean_todo/todofile/domain/repositories/toto_repository.dart';

class AddTodo {
  final TodoRepository repository;

  AddTodo(this.repository);

  Future<void> call(Todo todo) async {
    return await repository.addTodo(todo);
  }
}
