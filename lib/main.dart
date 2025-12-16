import 'package:flutter/material.dart';
import 'layout/admin_layout.dart';

void main() {
  runApp(const BankAdminApp());
}

class BankAdminApp extends StatelessWidget {
  const BankAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AdminLayout(),
    );
  }
}
