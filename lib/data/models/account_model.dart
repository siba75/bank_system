class AccountModel {
  final int accountId;
  final String accountNumber;
  final String accountType;
  final String balance;
  final String state;

  AccountModel({
    required this.accountId,
    required this.accountNumber,
    required this.accountType,
    required this.balance,
    required this.state,
  });

  factory AccountModel.fromJson(Map<String, dynamic> json) {
    return AccountModel(
      accountId: json['account_id'],
      accountNumber: json['account_number'],
      accountType: json['account_type'],
      balance: json['balance'],
      state: json['state'],
    );
  }
}
