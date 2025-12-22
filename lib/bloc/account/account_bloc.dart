import 'package:bank_system/core/secure_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repository/account_repository.dart';
import 'account_event.dart';
import 'account_state.dart';

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  final AccountRepository repository;

  AccountBloc(this.repository) : super(AccountInitial()) {
    on<CreateAccountEvent>((event, emit) async {
      emit(AccountLoading());
      final _token = await SecureStorage.read('accessToken');

      try {
        final result = await repository.createAccount(
          userId: 11, // من التوكن عادة
          accountType: event.accountType,
          token: '${_token}',
        );

        emit(AccountSuccess(result));
      } catch (e) {
        emit(AccountFailure(e.toString()));
      }
    });
  }
}
