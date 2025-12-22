import 'package:dio/dio.dart';
import '../models/account_model.dart';

class AccountRepository {
  final Dio dio;

  AccountRepository(this.dio);

  Future<AccountModel> createAccount({
    required int userId,
    required String accountType,
    final String? token,
    // required String token,
  }) async {
    final response = await dio.post(
      'http://localhost:3000/accounts/',
      data: {
        "userId": userId,
        "accountType": accountType,
      },
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      ),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      print("Response data: ${response.data}");
      print(" ✅✅✅✅: ${response.statusMessage}");

      return AccountModel.fromJson(response.data);
    } else {
      throw Exception("فشل إنشاء الحساب");
    }
  }
}
