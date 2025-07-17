import 'package:clean_todo/todofile/domain/entities/todo.dart';

abstract class TodoRepository {
  Future<void> addTodo(Todo todo);
  Future<void> deleteTodo(String id);
  Future<List<Todo>> getTodo();
}
