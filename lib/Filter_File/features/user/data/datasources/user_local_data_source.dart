import 'dart:convert';

import 'package:clean_todo/Filter_File/features/user/data/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class UserLocalDataSource {
  Future<void> cacheUsers(List<UserModel> users);
  Future<List<UserModel>> getCachedUser();
}

class UserLocalDataSourceImpl implements UserLocalDataSource {
  final SharedPreferences prefs;

  static const String _key = 'CACHED_USERS';

  UserLocalDataSourceImpl(this.prefs);

  @override
  Future<void> cacheUsers(List<UserModel> users) async {
    final jsonList = users.map((u) => jsonEncode(u.toJson())).toList();
    await prefs.setStringList((_key), jsonList);
  }

  @override
  Future<List<UserModel>> getCachedUser() async {
    final jsonList = prefs.getStringList(_key);
    if (jsonList == null) return [];
    return jsonList
        .map((json) => UserModel.fromJson(jsonDecode(json)))
        .toList();
  }
}
