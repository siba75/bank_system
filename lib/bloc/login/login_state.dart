import '../../data/models/login_response_model.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final LoginResponseModel data;
  LoginSuccess(this.data);
}

class LoginFailure extends LoginState {
  final String message;
  LoginFailure(this.message);
}
