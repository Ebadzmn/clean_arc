import 'package:clean_todo/Filter_File/core/error/failure.dart';
import 'package:clean_todo/Filter_File/features/user/data/datasources/user_local_data_source.dart';
import 'package:clean_todo/Filter_File/features/user/data/datasources/user_remote_data_source.dart';
import 'package:clean_todo/Filter_File/features/user/data/models/user_model.dart';
import 'package:clean_todo/Filter_File/features/user/domain/entities/user.dart';
import 'package:clean_todo/Filter_File/features/user/domain/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;
  final UserLocalDataSource localDataSource;

  UserRepositoryImpl(this.remoteDataSource, this.localDataSource);

  @override
  Future<Either<Failure, List<User>>> getUser() async {
    try {
      final users = await remoteDataSource.getUser();
      await localDataSource.cacheUsers(
          users.map((e) => UserModel(id: e.id, name: e.name)).toList());
      return Right(users);
    } catch (e) {
      final cachedUser = await localDataSource.getCachedUser();
      if (cachedUser.isNotEmpty) {
        return Right(cachedUser);
      } else {
        return Left(ServerFailure('error from server'));
      }
    }
  }
}
