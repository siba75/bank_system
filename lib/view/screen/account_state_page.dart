import 'package:bank_system/core/app_theem.dart';
import 'package:flutter/material.dart';

enum AccountStatus { active, frozen, suspended, closed }

extension AccountStatusExtension on AccountStatus {
  String get label {
    switch (this) {
      case AccountStatus.active:
        return 'نشط';
      case AccountStatus.frozen:
        return 'مجمّد';
      case AccountStatus.suspended:
        return 'موقوف';
      case AccountStatus.closed:
        return 'مغلق';
    }
  }

  Color get color {
    switch (this) {
      case AccountStatus.active:
        return AppColors.green;
      case AccountStatus.frozen:
        return AppColors.blue;
      case AccountStatus.suspended:
        return AppColors.yellow;
      case AccountStatus.closed:
        return AppColors.red;
    }
  }
}

class Account {
  final String id;
  final String number;
  final String owner;
  AccountStatus status;

  Account({
    required this.id,
    required this.number,
    required this.owner,
    required this.status,
  });
}

class AccountStatePage extends StatefulWidget {
  const AccountStatePage({super.key});

  @override
  State<AccountStatePage> createState() => _AccountStatePageState();
}

class _AccountStatePageState extends State<AccountStatePage> {
  final TextEditingController searchController = TextEditingController();

  List<Account> accounts = [
    Account(
      id: '1',
      number: '1000-0001',
      owner: ' name',
      status: AccountStatus.active,
    ),
    Account(
      id: '2',
      number: '2000-0002',
      owner: 'name ',
      status: AccountStatus.active,
    ),
    Account(
      id: '3',
      number: '3000-0003',
      owner: ' name',
      status: AccountStatus.frozen,
    ),
    Account(
      id: '4',
      number: '4000-0004',
      owner: ' name',
      status: AccountStatus.suspended,
    ),
  ];

  Account? selectedAccount;
  AccountStatus? newStatus;

  List<Account> get filteredAccounts {
    final query = searchController.text.trim();
    if (query.isEmpty) return accounts;
    return accounts
        .where((acc) => acc.number.contains(query) || acc.owner.contains(query))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,

        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // قائمة الحسابات
                  SizedBox(
                    width: constraints.maxWidth * 0.45,
                    child: Column(
                      children: [
                        TextField(
                          controller: searchController,
                          decoration: InputDecoration(
                            hintText:
                                'ابحث عن حساب برقم الحساب أو اسم المالك...',
                            prefixIcon: const Icon(Icons.search),
                            filled: true,
                            fillColor: AppColors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          onChanged: (value) => setState(() {}),
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                          child: ListView.builder(
                            itemCount: filteredAccounts.length,
                            itemBuilder: (context, index) {
                              final acc = filteredAccounts[index];
                              final isSelected = selectedAccount?.id == acc.id;
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedAccount = acc;
                                    newStatus = acc.status;
                                  });
                                },
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 6,
                                  ),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? AppColors.primary.withOpacity(0.1)
                                        : AppColors.white,
                                    border: Border.all(
                                      color: isSelected
                                          ? AppColors.primary
                                          : Colors.grey.shade300,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            acc.number,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            acc.owner,
                                            style: const TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: acc.status.color.withOpacity(
                                            0.2,
                                          ),
                                          border: Border.all(
                                            color: acc.status.color,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Text(
                                          acc.status.label,
                                          style: TextStyle(
                                            color: acc.status.color,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 24),
                  // لوحة تغيير الحالة
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: selectedAccount == null
                          ? const Center(
                              child: Text(
                                'اختر حساباً من القائمة',
                                style: TextStyle(color: Colors.grey),
                              ),
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'الحساب المختار',
                                  style: TextStyle(color: Colors.grey.shade600),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  selectedAccount!.number,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  selectedAccount!.owner,
                                  style: TextStyle(color: Colors.grey.shade600),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'الحالة الحالية',
                                  style: TextStyle(color: Colors.grey.shade700),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: selectedAccount!.status.color
                                        .withOpacity(0.2),
                                    border: Border.all(
                                      color: selectedAccount!.status.color,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    selectedAccount!.status.label,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: selectedAccount!.status.color,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'الحالة الجديدة',
                                  style: TextStyle(color: Colors.grey.shade700),
                                ),
                                const SizedBox(height: 8),
                                DropdownButtonFormField<AccountStatus>(
                                  value: newStatus,
                                  items: AccountStatus.values
                                      .map(
                                        (status) => DropdownMenuItem(
                                          value: status,
                                          child: Text(status.label),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      newStatus = value;
                                    });
                                  },
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    filled: true,
                                    fillColor: AppColors.background,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: AppColors.yellow.withOpacity(0.2),
                                    border: Border.all(color: AppColors.yellow),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: RichText(
                                    text: const TextSpan(
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.black87,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: 'تنبيه: ',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        TextSpan(
                                          text:
                                              'تغيير حالة الحساب قد يؤثر على العمليات المصرفية.',
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      if (selectedAccount != null &&
                                          newStatus != null) {
                                        setState(() {
                                          selectedAccount!.status = newStatus!;
                                        });
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primary,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 16,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: const Text(
                                      'تأكيد التغيير',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
