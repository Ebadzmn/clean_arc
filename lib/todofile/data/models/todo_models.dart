import 'package:clean_todo/todofile/domain/entities/todo.dart';

class TodoModels extends Todo {
  TodoModels({required super.id, required super.title});

  factory TodoModels.fromJson(Map<String, dynamic> json) {
    return TodoModels(id: json['id'], title: json['title']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title};
  }
}
