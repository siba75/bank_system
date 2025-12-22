import '../../data/models/account_model.dart';

abstract class AccountState {}

class AccountInitial extends AccountState {}

class AccountLoading extends AccountState {}

class AccountSuccess extends AccountState {
  final AccountModel account;
  AccountSuccess(this.account);
}

class AccountFailure extends AccountState {
  final String message;
  AccountFailure(this.message);
}
