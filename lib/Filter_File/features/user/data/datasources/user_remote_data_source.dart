import 'dart:convert';
import 'package:clean_todo/Filter_File/features/user/data/models/user_model.dart';
import 'package:http/http.dart' as http;

abstract class UserRemoteDataSource {
  Future<List<UserModel>> getUser();
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  @override
  Future<List<UserModel>> getUser() async {
    final response =
        await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));
    if (response.statusCode == 200) {
      final List list = jsonDecode(response.body);
      return list.map((json) => UserModel.fromJson(json)).toList();
    } else {
      throw Exception('API FAIELD');
    }
  }
}
