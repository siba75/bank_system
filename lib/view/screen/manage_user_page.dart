import 'package:flutter/material.dart';
import 'package:bank_system/core/app_theem.dart';

class User {
  final String id;
  String name;
  String email;
  String role;
  final String status;
  final String createdAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.status,
    required this.createdAt,
  });
}

class ManageUsersPage extends StatefulWidget {
  const ManageUsersPage({super.key});

  @override
  State<ManageUsersPage> createState() => _ManageUsersPageState();
}

class _ManageUsersPageState extends State<ManageUsersPage> {
  List<User> users = [
    User(
      id: '1',
      name: 'name',
      email: 'ahmed@bank.com',
      role: 'مدير',
      status: 'نشط',
      createdAt: '2024-01-15',
    ),
    User(
      id: '2',
      name: 'name',
      email: 'fatima@bank.com',
      role: 'محاسب',
      status: 'نشط',
      createdAt: '2024-02-20',
    ),
    User(
      id: '3',
      name: ' name',
      email: 'mahmoud@bank.com',
      role: 'موظف',
      status: 'نشط',
      createdAt: '2024-03-10',
    ),
    User(
      id: '4',
      name: 'name',
      email: 'sarah@bank.com',
      role: 'موظف',
      status: 'موقوف',
      createdAt: '2024-04-05',
    ),
  ];

  bool showModal = false;
  bool editMode = false;
  User? selectedUser;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  String selectedRole = 'موظف';
  final TextEditingController passwordController = TextEditingController();

  void openModal({User? user}) {
    if (user != null) {
      editMode = true;
      selectedUser = user;
      nameController.text = user.name;
      emailController.text = user.email;
      selectedRole = user.role;
    } else {
      editMode = false;
      selectedUser = null;
      nameController.clear();
      emailController.clear();
      passwordController.clear();
      selectedRole = 'موظف';
    }

    setState(() => showModal = true);
  }

  void saveUser() {
    if (!_formKey.currentState!.validate()) return;

    if (editMode && selectedUser != null) {
      setState(() {
        selectedUser!.name = nameController.text;
        selectedUser!.email = emailController.text;
        selectedUser!.role = selectedRole;
      });
    } else {
      setState(() {
        users.add(
          User(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            name: nameController.text,
            email: emailController.text,
            role: selectedRole,
            status: 'نشط',
            createdAt: DateTime.now().toString().split(' ')[0],
          ),
        );
      });
    }

    setState(() => showModal = false);
  }

  void deleteUser(User user) {
    setState(() {
      users.removeWhere((u) => u.id == user.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        // appBar: AppBar(
        //   title: const Text('إدارة المستخدمين'),
        //   backgroundColor: AppColors.primary,
        // ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // زر إضافة مستخدم
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return StatefulBuilder(
                            builder: (context, setState) {
                              String name = '';
                              String email = '';
                              String role = 'موظف';
                              String password = '';

                              return AlertDialog(
                                title: const Text(
                                  'إضافة مستخدم جديد',
                                  style: TextStyle(color: AppColors.primary),
                                ),
                                content: SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      TextField(
                                        decoration: const InputDecoration(
                                          labelText: 'الاسم الكامل',
                                          border: OutlineInputBorder(),
                                        ),
                                        onChanged: (value) => name = value,
                                      ),
                                      const SizedBox(height: 12),
                                      TextField(
                                        decoration: const InputDecoration(
                                          labelText: 'البريد الإلكتروني',
                                          border: OutlineInputBorder(),
                                        ),
                                        onChanged: (value) => email = value,
                                      ),
                                      const SizedBox(height: 12),
                                      DropdownButtonFormField<String>(
                                        value: role,
                                        items: const [
                                          DropdownMenuItem(
                                            value: 'مدير',
                                            child: Text('مدير'),
                                          ),
                                          DropdownMenuItem(
                                            value: 'محاسب',
                                            child: Text('محاسب'),
                                          ),
                                          DropdownMenuItem(
                                            value: 'موظف',
                                            child: Text('موظف'),
                                          ),
                                        ],
                                        onChanged: (value) {
                                          if (value != null)
                                            setState(() => role = value);
                                        },
                                        decoration: const InputDecoration(
                                          labelText: 'الدور الوظيفي',
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      TextField(
                                        obscureText: true,
                                        decoration: const InputDecoration(
                                          labelText: 'كلمة المرور',
                                          border: OutlineInputBorder(),
                                        ),
                                        onChanged: (value) => password = value,
                                      ),
                                    ],
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('إلغاء'),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      print(
                                        'Name: $name, Email: $email, Role: $role, Password: $password',
                                      );
                                      Navigator.pop(context);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primary,
                                    ),
                                    child: const Text(
                                      'إضافة المستخدم +',
                                      style: TextStyle(
                                        color: AppColors.background,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      backgroundColor: AppColors.primary,
                    ),
                    child: const Text(
                      ' + إضافة مستخدم جديد',
                      style: TextStyle(color: AppColors.background),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // جدول المستخدمين
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('الاسم')),
                      DataColumn(label: Text('البريد الإلكتروني')),
                      DataColumn(label: Text('الدور الوظيفي')),
                      DataColumn(label: Text('الحالة')),
                      DataColumn(label: Text('تاريخ الإنشاء')),
                      DataColumn(label: Text('الإجراءات')),
                    ],
                    rows: users
                        .map(
                          (user) => DataRow(
                            cells: [
                              DataCell(Text(user.name)),
                              DataCell(Text(user.email)),
                              DataCell(
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.pink.shade50,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    user.role,
                                    style: const TextStyle(color: Colors.pink),
                                  ),
                                ),
                              ),
                              DataCell(
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: user.status == 'نشط'
                                        ? Colors.green.shade50
                                        : Colors.red.shade50,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    user.status,
                                    style: TextStyle(
                                      color: user.status == 'نشط'
                                          ? Colors.green
                                          : Colors.red,
                                    ),
                                  ),
                                ),
                              ),
                              DataCell(Text(user.createdAt)),
                              DataCell(
                                Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.edit,
                                        color: Colors.blue,
                                      ),
                                      onPressed: () => openModal(user: user),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                      ),
                                      onPressed: () => deleteUser(user),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: showModal ? null : null,
      ),
    );
  }
}
