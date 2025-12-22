import 'package:bank_system/core/secure_storage.dart';
import 'package:bank_system/data/models/login_response_model.dart';
import 'package:dio/dio.dart';
import '../models/signup_model.dart';

class AuthRepository {
  final Dio dio;

  AuthRepository(this.dio);

  Future<void> signUp(SignUpModel model) async {
    final response = await dio.post(
      'http://localhost:3000/authentication/signup',
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'accept': 'application/json'
        },
      ),
      data: model.toJson(),
    );

    if (response.statusCode != 201) {
      print("Response status: ${response.statusMessage}");
      throw Exception('فشل إنشاء الحساب');
    }
  }

// log in method
  Future<LoginResponseModel> login({
    required String email,
    required String password,
  }) async {
    final response = await dio.post(
      'http://localhost:3000/authentication/signin',
      options: Options(
        headers: {
          'Content-Type': 'application/json',
        },
      ),
      data: {
        "email": email,
        "password": password,
      },
    );

    if (response.statusCode == 200) {
      final token = response.data['accessToken'];
      await SecureStorage.write('accessToken', token);
      return LoginResponseModel.fromJson(response.data);
    } else {
      throw Exception("فشل تسجيل الدخول");
    }
  }
}
