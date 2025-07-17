import 'dart:convert';

import 'package:clean_todo/todofile/data/models/todo_models.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TodoLocalDataSource {
  final SharedPreferences prefs;

  static const _key = 'TODOS';

  TodoLocalDataSource(this.prefs);

  Future<List<TodoModels>> getTodos() async {
    final data = prefs.getStringList(_key) ?? [];
    return data.map((e) => TodoModels.fromJson(jsonDecode(e))).toList();
  }

  Future<void> saveTodos(List<TodoModels> todos) async {
    final data = todos.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(_key, data);
  }
}
