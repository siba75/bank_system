abstract class AccountEvent {}

class CreateAccountEvent extends AccountEvent {
  final String accountType;

  CreateAccountEvent(this.accountType);
}
