import 'package:bank_system/bloc/account/account_bloc.dart';
import 'package:bank_system/bloc/login/login_bloc.dart';
import 'package:bank_system/bloc/signup/signup_bloc.dart';
import 'package:bank_system/data/repository/account_repository.dart';
import 'package:bank_system/data/repository/auth_repository.dart';
import 'package:bank_system/view/screen/auth/login_screen.dart';
import 'package:bank_system/view/screen/auth/signup_screen.dart';
import 'package:bank_system/view/screen/create_account_screen.dart';
import 'package:bank_system/view/screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'view/layout/admin_layout.dart';
import 'package:dio/dio.dart';

void main() {
  final dio = Dio();

  runApp(BankAdminApp(dio));
}

class BankAdminApp extends StatelessWidget {
  final Dio dio;
  const BankAdminApp(this.dio, {super.key});

  @override
  Widget build(BuildContext context) {
    final authRepository = AuthRepository(dio);

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AccountBloc(AccountRepository(Dio())),
          child: const CreateAccountScreen(),
        ),
        BlocProvider(
          create: (_) => SignUpBloc(authRepository),
        ),
        BlocProvider(
          create: (_) => LoginBloc(authRepository),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          "/signup": (_) => SignUpScreen(),
          "/login": (_) => LoginScreen(),
          "/home": (_) => const HomeScreen(),
          "/create_account": (_) => CreateAccountScreen(),
        },
        initialRoute: "/signup",
      ),
    );
  }
}
