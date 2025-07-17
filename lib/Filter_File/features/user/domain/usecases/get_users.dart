import 'package:clean_todo/Filter_File/core/error/failure.dart';
import 'package:clean_todo/Filter_File/features/user/domain/entities/user.dart';
import 'package:clean_todo/Filter_File/features/user/domain/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetUsers {
  final UserRepository repository;

  GetUsers(this.repository);

  Future<Either<Failure, List<User>>> call() => repository.getUser();
}
