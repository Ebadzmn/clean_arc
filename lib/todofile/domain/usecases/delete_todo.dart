import 'package:clean_todo/todofile/domain/repositories/toto_repository.dart';

class DeleteTodo {
  final TodoRepository repository;

  DeleteTodo(this.repository);

  Future<void> call(String id) async {
    return await repository.deleteTodo(id);
  }
}
