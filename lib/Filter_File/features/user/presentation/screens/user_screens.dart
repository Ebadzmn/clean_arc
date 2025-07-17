import 'package:clean_todo/Filter_File/features/user/data/datasources/user_local_data_source.dart';
import 'package:clean_todo/Filter_File/features/user/data/datasources/user_remote_data_source.dart';
import 'package:clean_todo/Filter_File/features/user/data/repositories/user_repository_impl.dart';
import 'package:clean_todo/Filter_File/features/user/domain/usecases/get_users.dart';
import 'package:clean_todo/Filter_File/features/user/presentation/bloc/userapi_bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserScreens extends StatelessWidget {
  final SharedPreferences prefs;
  const UserScreens({super.key, required this.prefs});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => UserapiBloc(
        GetUsers(
          UserRepositoryImpl(
            UserRemoteDataSourceImpl(),
            UserLocalDataSourceImpl(prefs),
          ),
        ),
      )..add(loadUserEvent()),
      child: Scaffold(
        body: SafeArea(
            child: Column(
          children: [
            Expanded(
              child: BlocBuilder<UserapiBloc, UserapiState>(
                  builder: (context, state) {
                if (state is UserLoading) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (state is UserLoaded) {
                  return ListView.builder(
                    itemCount: state.users.length,
                    itemBuilder: (context, index) {
                      final Users = state.users[index];
                      return ListTile(
                        title: Text(Users.name),
                        subtitle: Text('ID : ${Users.id}'),
                      );
                    },
                  );
                }
                return SizedBox();
              }),
            )
          ],
        )),
      ),
    );
  }
}
