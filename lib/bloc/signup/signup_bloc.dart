import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/signup_model.dart';
import '../../data/repository/auth_repository.dart';
import 'signup_event.dart';
import 'signup_state.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  final AuthRepository repository;

  SignUpBloc(this.repository) : super(SignUpInitial()) {
    on<SignUpSubmitted>((event, emit) async {
      emit(SignUpLoading());

      try {
        await repository.signUp(
          SignUpModel(
            fullName: event.fullName,
            email: event.email,
            phoneNumber: event.phoneNumber,
            password: event.password,
            nationalId: event.nationalId,
            role: "CUSTOMER",
          ),
        );

        emit(SignUpSuccess());
      } catch (e) {
        emit(SignUpFailure(e.toString()));
      }
    });
  }
}
