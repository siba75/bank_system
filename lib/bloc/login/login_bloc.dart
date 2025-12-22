import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repository/auth_repository.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository repository;

  LoginBloc(this.repository) : super(LoginInitial()) {
    on<LoginSubmitted>((event, emit) async {
      emit(LoginLoading());

      try {
        final result = await repository.login(
          email: event.email,
          password: event.password,
        );

        emit(LoginSuccess(result));
      } catch (e) {
        emit(LoginFailure(e.toString()));
      }
    });
  }
}
