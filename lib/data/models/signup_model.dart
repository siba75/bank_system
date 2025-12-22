class SignUpModel {
  final String fullName;
  final String email;
  final String phoneNumber;
  final String password;
  final String nationalId;
  final String role;

  SignUpModel({
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.password,
    required this.nationalId,
    required this.role,
  });

  Map<String, dynamic> toJson() {
    return {
      "fullName": fullName,
      "email": email,
      "phoneNumber": phoneNumber,
      "password": password,
      "nationalId": nationalId,
      "role": "CUSTOMER",
    };
  }
}
