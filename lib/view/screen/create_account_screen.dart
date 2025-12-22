import 'package:bank_system/view/widget/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/account/account_bloc.dart';
import '../../bloc/account/account_event.dart';
import '../../bloc/account/account_state.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  String selectedType = "CHECKING";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 194, 200, 211),
      appBar: AppBar(
        title: const Text("إنشاء حساب"),
        backgroundColor: const Color.fromARGB(255, 52, 77, 100),
      ),
      body: BlocListener<AccountBloc, AccountState>(
        listener: (context, state) {
          if (state is AccountSuccess) {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text("تم بنجاح"),
                content: Text(
                  "رقم الحساب: ${state.account.accountNumber}",
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("موافق"),
                  ),
                ],
              ),
            );
          }

          if (state is AccountFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                value: selectedType,
                items: const [
                  DropdownMenuItem(
                    value: "CHECKING",
                    child: Text("Checking Account"),
                  ),
                  DropdownMenuItem(
                    value: "SAVINGS",
                    child: Text("Savings Account"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedType = value!;
                  });
                },
                decoration: const InputDecoration(
                  labelText: "نوع الحساب",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 30),
              BlocBuilder<AccountBloc, AccountState>(
                builder: (context, state) {
                  if (state is AccountLoading) {
                    return const CircularProgressIndicator();
                  }

                  return CustomButton(
                    text: "إنشاء الحساب",
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text("تأكيد"),
                          content: const Text(
                            "هل أنت متأكد من إنشاء الحساب؟",
                          ),
                          actions: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text("إلغاء"),
                                ),
                                SizedBox(height: 10),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    context
                                        .read<AccountBloc>()
                                        .add(CreateAccountEvent(selectedType));
                                  },
                                  child: const Text('تأكيد'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
