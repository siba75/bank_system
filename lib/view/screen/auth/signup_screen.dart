import 'package:bank_system/bloc/signup/signup_bloc.dart';
import 'package:bank_system/bloc/signup/signup_event.dart';
import 'package:bank_system/bloc/signup/signup_state.dart';
import 'package:bank_system/view/widget/custom_button.dart';
import 'package:bank_system/view/widget/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../bloc/signup/signup_bloc.dart';
// import '../../bloc/signup/signup_event.dart';
// import '../../bloc/signup/signup_state.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fullNameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final phoneController = TextEditingController();
    final nationalIdController = TextEditingController();

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 194, 200, 211),
      body: BlocListener<SignUpBloc, SignUpState>(
        listener: (context, state) {
          if (state is SignUpSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("تم إنشاء الحساب بنجاح")),
            );
          } else if (state is SignUpFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
              // print("Sign Up Failed: ${state.message}"),
            );
            print("Sign Up Failed: ${state.message}");
            print("Full Name: 3333333");
          }
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: ListView(
              children: [
                const SizedBox(height: 20),
                // صورة المسجد
                Image.asset("images/logo2.png", height: 200),
                const SizedBox(height: 20),
                CustomTextField(
                  hint: "full name",
                  icon: Icons.person,
                  controller: fullNameController,
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  hint: "phone",
                  icon: Icons.phone,
                  controller: phoneController,
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  hint: "national id",
                  icon: Icons.badge,
                  controller: nationalIdController,
                ),
                SizedBox(
                  height: 20,
                ),
                CustomTextField(
                  hint: "email",
                  icon: Icons.email,
                  controller: emailController,
                ),
                SizedBox(
                  height: 20,
                ),
                CustomTextField(
                  hint: "password",
                  icon: Icons.lock,
                  obscure: true,
                  controller: passwordController,
                ),
                SizedBox(
                  height: 20,
                ),
                const SizedBox(height: 20),
                BlocBuilder<SignUpBloc, SignUpState>(
                  builder: (context, state) {
                    if (state is SignUpLoading) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    return CustomButton(
                      text: "Sign Up",
                      onPressed: () {
                        context.read<SignUpBloc>().add(
                              SignUpSubmitted(
                                fullName: fullNameController.text,
                                email: emailController.text,
                                phoneNumber: phoneController.text,
                                password: passwordController.text,
                                nationalId: nationalIdController.text,
                              ),
                            );
                      },
                    );
                  },
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, "/login");
                  },
                  child: Text(
                    "Have an account? Login",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
