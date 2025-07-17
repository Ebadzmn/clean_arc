part of 'userapi_bloc.dart';

abstract class UserapiEvent extends Equatable {
  const UserapiEvent();

  @override
  List<Object> get props => [];
}

class loadUserEvent extends UserapiEvent {}
