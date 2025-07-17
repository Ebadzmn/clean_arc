part of 'userapi_bloc.dart';

sealed class UserapiState extends Equatable {
  const UserapiState();

  @override
  List<Object> get props => [];
}

final class UserapiInitial extends UserapiState {}

final class UserLoading extends UserapiState {}

final class UserLoaded extends UserapiState {
  final List<User> users;

  UserLoaded(this.users);

  @override
  List<Object> get props => [users];
}

final class UserError extends UserapiState {}
