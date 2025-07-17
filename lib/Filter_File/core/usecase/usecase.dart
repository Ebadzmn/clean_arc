import 'package:clean_todo/Filter_File/core/error/failure.dart';
import 'package:dartz/dartz.dart';

typedef Usecase<Type, Params> = Future<Either<Failure, Type>>;
