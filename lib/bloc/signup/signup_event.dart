abstract class SignUpEvent {}

class SignUpSubmitted extends SignUpEvent {
  final String fullName;
  final String email;
  final String phoneNumber;
  final String password;
  final String nationalId;

  SignUpSubmitted({
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.password,
    required this.nationalId,
  });
}
