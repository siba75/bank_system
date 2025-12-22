import 'package:bank_system/bloc/login/login_bloc.dart';
import 'package:bank_system/bloc/login/login_event.dart';
import 'package:bank_system/bloc/login/login_state.dart';
import 'package:bank_system/view/widget/custom_button.dart';
import 'package:bank_system/view/widget/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

//import 'package:mosque_project/Controllers/auth_controller.dart';
// import '../widgets/custom_textfield.dart';
// import '../widgets/custom_button.dart';
//import 'package:get/get.dart';
//import 'package:get_storage/get_storage.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  //final AuthController authController = Get.put(AuthController());

  // TextEditingController emailController = TextEditingController();
  // TextEditingController passwordContrller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
        backgroundColor: const Color.fromARGB(255, 194, 200, 211),
        body: BlocListener<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state is LoginSuccess) {
              Navigator.pushNamed(context, "/home");
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("تم تسجيل الدخول بنجاح")),
              );

              // 🔐 هنا يمكنك حفظ التوكن
              print("AccessToken: ${state.data.accessToken}");
              print("RefreshToken: ${state.data.refreshToken}");
            }

            if (state is LoginFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: ListView(children: [
              Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pushNamed(context, "/signup"),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // صورة المسجد
                  Image.asset("images/logo2.png", height: 200),
                  const SizedBox(height: 30),
                  // const Text(
                  //   "Login",
                  //   style: TextStyle(
                  //       fontSize: 24,
                  //       fontWeight: FontWeight.bold,
                  //       color: Colors.white),
                  // ),
                  const SizedBox(height: 20),

                  CustomTextField(
                      hint: "email",
                      icon: Icons.email,
                      controller: emailController),
                  const SizedBox(height: 15),
                  CustomTextField(
                      hint: "password",
                      icon: Icons.lock,
                      obscure: true,
                      controller: passwordController),
                  const SizedBox(height: 25),

                  CustomButton(
                    text: "login",
                    onPressed: () {
                      context.read<LoginBloc>().add(
                            LoginSubmitted(
                              email: emailController.text,
                              password: passwordController.text,
                            ),
                          );
                    },
                  ),

                  const SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    height: 20,
                    child: InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, "/signup");
                      },
                      child: Text(
                        "Don't have an account? Sign Up",
                        style: TextStyle(
                            color: const Color.fromARGB(255, 10, 9, 9),
                            fontSize: 16,
                            textBaseline: TextBaseline.alphabetic),
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),
                  // Image.asset("images/Vector(1).png", height: 40),
                ],
              ),
            ]),
          ),
        ));
  }
}
