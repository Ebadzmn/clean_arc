import 'package:clean_todo/todofile/data/data_sources/todo_local_data_source.dart';
import 'package:clean_todo/todofile/data/models/todo_models.dart';
import 'package:clean_todo/todofile/domain/entities/todo.dart';
import 'package:clean_todo/todofile/domain/repositories/toto_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoLocalDataSource localDataSource;

  TodoRepositoryImpl(this.localDataSource);

  @override
  Future<void> addTodo(Todo todo) async {
    // TODO: implement addTodo
    final todos = await localDataSource.getTodos();
    todos.add(TodoModels(id: todo.id, title: todo.title));
    await localDataSource.saveTodos(todos);
  }

  @override
  Future<void> deleteTodo(String id) async {
    // TODO: implement deleteTodo
    final todos = await localDataSource.getTodos();
    todos.removeWhere((element) => element.id == id);
    await localDataSource.saveTodos(todos);
  }

  @override
  Future<List<Todo>> getTodo() async {
    // TODO: implement getTodo
    return await localDataSource.getTodos();
  }
}
