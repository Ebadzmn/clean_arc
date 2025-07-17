import 'package:bloc/bloc.dart';
import 'package:clean_todo/Filter_File/features/user/domain/entities/user.dart';
import 'package:clean_todo/Filter_File/features/user/domain/usecases/get_users.dart';
import 'package:equatable/equatable.dart';

part 'userapi_event.dart';
part 'userapi_state.dart';

class UserapiBloc extends Bloc<UserapiEvent, UserapiState> {
  final GetUsers getUsers;
  UserapiBloc(this.getUsers) : super(UserapiInitial()) {
    on<loadUserEvent>((event, emit) async {
      // TODO: implement event handler
      emit(UserLoading());
      final result = await getUsers();
      result.fold(
          (Failure) => emit(UserError()), (users) => emit(UserLoaded(users)));
    });
  }
}
